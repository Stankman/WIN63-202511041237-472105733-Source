package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_2010;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   
   public class ColorGridCtrl
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _SafeStr_8877:_SafeCls_5986;
      
      private var _parentCallback:Function;
      
      private var _SafeStr_7736:Vector.<_SafeCls_2010>;
      
      private var _SafeStr_7068:IItemGridWindow;
      
      private var _SafeStr_7304:int = -1;
      
      private var _SafeStr_8192:BitmapData;
      
      private var _SafeStr_7135:BitmapData;
      
      private var _SafeStr_8226:BitmapData;
      
      private var _disposed:Boolean = false;
      
      public function ColorGridCtrl(param1:HabboGroupsManager, param2:Function)
      {
         super();
         _SafeStr_2590 = param1;
         _parentCallback = param2;
      }
      
      public function get selectedColorIndex() : int
      {
         return _SafeStr_7304;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_7736 != null && _SafeStr_7068 != null;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_7068)
            {
               _SafeStr_7068.destroyGridItems();
               _SafeStr_7068 = null;
            }
            if(_SafeStr_7135)
            {
               _SafeStr_7135.dispose();
               _SafeStr_7135 = null;
            }
            if(_SafeStr_8226)
            {
               _SafeStr_8226.dispose();
               _SafeStr_8226 = null;
            }
            if(_SafeStr_7135)
            {
               _SafeStr_7135.dispose();
               _SafeStr_7135 = null;
            }
            if(_SafeStr_8192)
            {
               _SafeStr_8192.dispose();
               _SafeStr_8192 = null;
            }
            _SafeStr_2590 = null;
            _SafeStr_8877 = null;
            _disposed = true;
         }
      }
      
      public function createAndAttach(param1:_SafeCls_5986, param2:String, param3:Vector.<_SafeCls_2010>) : void
      {
         if(_SafeStr_7068 != null || param1 == null || param2 == null || param3 == null)
         {
            return;
         }
         _SafeStr_8877 = param1;
         _SafeStr_7736 = param3;
         _SafeStr_7068 = _SafeStr_8877.findChildByName(param2) as IItemGridWindow;
         _SafeStr_7135 = getBitmap("color_chooser_bg");
         _SafeStr_8226 = getBitmap("color_chooser_fg");
         _SafeStr_8192 = getBitmap("color_chooser_selected");
         for each(var _loc5_ in _SafeStr_7736)
         {
            var _loc4_:_SafeCls_5986 = _SafeStr_2590.getXmlWindow("badge_color_item") as _SafeCls_5986;
            _loc4_.procedure = onClick;
            null.background = true;
            null.color = 4290689957;
            null.width = _SafeStr_7135.width;
            null.height = _SafeStr_7135.height;
            setGridItemBitmap(null,"background",_SafeStr_7135,true,null);
            setGridItemBitmap(null,"foreground",_SafeStr_8226,true,_loc5_);
            setGridItemBitmap(null,"selected",_SafeStr_8192,false,null);
            _SafeStr_7068.addGridItem(null);
         }
      }
      
      private function setGridItemBitmap(param1:_SafeCls_5986, param2:String, param3:BitmapData, param4:Boolean, param5:_SafeCls_2010 = null) : void
      {
         var _loc7_:BitmapData = null;
         var _loc6_:_SafeCls_6139 = param1.findChildByName(param2) as _SafeCls_6139;
         if(_loc6_ != null)
         {
            _loc7_ = param3.clone();
            if(param5 != null)
            {
               _loc7_.colorTransform(_loc7_.rect,new ColorTransform(param5.red / 255,param5.green / 255,param5.blue / 255));
            }
            _loc6_.bitmap = _loc7_;
            _loc6_.visible = param4;
         }
      }
      
      public function setSelectedColorIndex(param1:int, param2:Boolean = true) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(_SafeStr_7304 != param1 && param1 < _SafeStr_7068.numGridItems)
         {
            setSelectedItemVisibility(_SafeStr_7304,false);
            _SafeStr_7304 = param1;
            setSelectedItemVisibility(_SafeStr_7304,true);
         }
         if(param2 && _parentCallback != null)
         {
            _parentCallback(this);
         }
      }
      
      public function setSelectedColorById(param1:int) : void
      {
         var _loc2_:int = 0;
         if(!isInitialized)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7736.length)
         {
            if(_SafeStr_7736[_loc2_].id == param1)
            {
               setSelectedColorIndex(_loc2_);
               return;
            }
            _loc2_++;
         }
         setSelectedColorIndex(0);
      }
      
      public function getSelectedColorId() : int
      {
         var _loc1_:_SafeCls_2010 = getSelectedColorData();
         if(_loc1_ != null)
         {
            return _loc1_.id;
         }
         return 0;
      }
      
      public function getSelectedColorData() : _SafeCls_2010
      {
         if(_SafeStr_7736 != null && _SafeStr_7304 >= 0 && _SafeStr_7304 < _SafeStr_7736.length)
         {
            return _SafeStr_7736[_SafeStr_7304];
         }
         return null;
      }
      
      private function getBitmap(param1:String) : BitmapData
      {
         var _loc3_:BitmapData = null;
         var _loc2_:BitmapDataAsset = _SafeStr_2590.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_)
         {
            _loc3_ = _loc2_.content as BitmapData;
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         throw new Exception("Failed to load bitmap asset " + param1 + " in ColorGridWidget");
      }
      
      private function setSelectedItemVisibility(param1:int, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         if(param1 < 0 || param1 >= _SafeStr_7068.numGridItems)
         {
            return;
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_7068.getGridItemAt(param1) as _SafeCls_5986;
         if(_loc4_ != null)
         {
            _loc3_ = _loc4_.findChildByName("selected") as _SafeCls_5959;
            if(_loc3_ != null)
            {
               _loc3_.visible = param2;
            }
         }
      }
      
      private function onClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         setSelectedColorIndex(_SafeStr_7068.getGridItemIndex(param2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2010 = "_-T1A"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_7068 = "_-S8"
 * @identifier _SafeStr_7135 = "_-41J"
 * @identifier _SafeStr_7304 = "_-wd"
 * @identifier _SafeStr_7736 = "_-028"
 * @identifier _SafeStr_8192 = "_-O1X"
 * @identifier _SafeStr_8226 = "_-6U"
 * @identifier _SafeStr_8877 = "_-A1a"
 */
