package com.sulake.habbo.groups.badge
{
   import _SafePkg_162._SafeCls_2004;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.groups.HabboGroupsManager;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeSelectPartCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _SafeStr_6747:BadgeEditorCtrl;
      
      private var _SafeStr_6971:Vector.<BadgeEditorPartItem>;
      
      private var _SafeStr_7062:Vector.<BadgeEditorPartItem>;
      
      private var _SafeStr_6744:BadgeLayerOptions;
      
      private var _SafeStr_6660:_SafeCls_5986;
      
      private var _SafeStr_7340:_SafeCls_6139;
      
      private var _disposed:Boolean = false;
      
      public function BadgeSelectPartCtrl(param1:HabboGroupsManager, param2:BadgeEditorCtrl)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_6747 = param2;
      }
      
      public function get layerOptions() : BadgeLayerOptions
      {
         return _SafeStr_6744;
      }
      
      public function set layerOptions(param1:BadgeLayerOptions) : void
      {
         _SafeStr_6744 = param1;
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(!_disposed)
         {
            if(_SafeStr_6747.partSelectGrid != null && _SafeStr_6747.partSelectGrid.numGridItems > 0)
            {
               _SafeStr_6747.partSelectGrid.destroyGridItems();
            }
            if(_SafeStr_7062)
            {
               for each(_loc1_ in _SafeStr_7062)
               {
                  _loc1_.dispose();
               }
               _SafeStr_7062 = null;
            }
            if(_SafeStr_6971)
            {
               for each(_loc1_ in _SafeStr_6971)
               {
                  _loc1_.dispose();
               }
               _SafeStr_6971 = null;
            }
            _SafeStr_6744 = null;
            _SafeStr_7340 = null;
            _SafeStr_6660 = null;
            _SafeStr_6747 = null;
            _SafeStr_2590 = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function getSelectedPartIndex() : int
      {
         var _loc1_:int = -1;
         if(_SafeStr_6744 != null && _SafeStr_6747.partSelectGrid != null && _SafeStr_6660 != null)
         {
            _loc1_ = _SafeStr_6747.partSelectGrid.getGridItemIndex(_SafeStr_6660);
            if(_loc1_ != -1 && _SafeStr_6744.layerIndex != BadgeLayerCtrl.BASE_LAYER_INDEX)
            {
               _loc1_ -= 1;
            }
         }
         return _loc1_;
      }
      
      public function loadData() : void
      {
         if(_SafeStr_7062 != null || _SafeStr_6971 != null)
         {
            return;
         }
         _SafeStr_7062 = new Vector.<BadgeEditorPartItem>();
         for each(var _loc1_ in _SafeStr_2590.guildEditorData.baseParts)
         {
            _SafeStr_7062.push(new BadgeEditorPartItem(_SafeStr_2590,this,_SafeStr_7062.length,BadgeEditorPartItem.BASE_PART,null));
         }
         _SafeStr_6971 = new Vector.<BadgeEditorPartItem>();
         _SafeStr_6971.push(new BadgeEditorPartItem(_SafeStr_2590,this,-1,BadgeEditorPartItem.LAYER_PART));
         for each(_loc1_ in _SafeStr_2590.guildEditorData.layerParts)
         {
            _SafeStr_6971.push(new BadgeEditorPartItem(_SafeStr_2590,this,_SafeStr_6971.length - 1,BadgeEditorPartItem.LAYER_PART,null));
         }
      }
      
      public function updateGrid() : void
      {
         _SafeStr_6660 = null;
         _SafeStr_7340 = null;
         _SafeStr_6744 = _SafeStr_6747.currentLayerOptions.clone();
         _SafeStr_6747.partSelectGrid.destroyGridItems();
         if(_SafeStr_6744.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            for each(var _loc1_ in _SafeStr_7062)
            {
               _SafeStr_6747.partSelectGrid.addGridItem(createGridItem(null));
            }
         }
         else
         {
            for each(_loc1_ in _SafeStr_6971)
            {
               _SafeStr_6747.partSelectGrid.addGridItem(createGridItem(null));
            }
         }
      }
      
      private function createGridItem(param1:BadgeEditorPartItem) : _SafeCls_5986
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_2590.getXmlWindow("badge_part_item") as _SafeCls_5986;
         _loc2_.procedure = onPartMouseEvent;
         setGridItemImage(_loc2_,param1);
         return _loc2_;
      }
      
      public function onBaseImageLoaded(param1:BadgeEditorPartItem) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         if(_SafeStr_6744 != null && _SafeStr_6744.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX && Boolean(_SafeStr_6747.partSelectContainer.visible))
         {
            _loc2_ = _SafeStr_6747.partSelectGrid.getGridItemAt(param1.partIndex) as _SafeCls_5986;
            setGridItemImage(_loc2_,param1);
         }
      }
      
      public function onLayerImageLoaded(param1:BadgeEditorPartItem) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         if(_SafeStr_6744 != null && _SafeStr_6744.layerIndex != BadgeLayerCtrl.BASE_LAYER_INDEX && Boolean(_SafeStr_6747.partSelectContainer.visible))
         {
            _loc2_ = _SafeStr_6747.partSelectGrid.getGridItemAt(param1.partIndex + 1) as _SafeCls_5986;
            setGridItemImage(_loc2_,param1);
         }
      }
      
      private function setGridItemImage(param1:_SafeCls_5986, param2:BadgeEditorPartItem) : void
      {
         var _loc5_:_SafeCls_6139 = null;
         var _loc4_:BitmapData = param2.getComposite(_SafeStr_6744);
         if(_loc4_ != null)
         {
            _loc5_ = param1.findChildByName("part") as _SafeCls_6139;
            _loc5_.bitmap = new BitmapData(_loc4_.width,_loc4_.height);
            _loc5_.bitmap.copyPixels(_loc4_,_loc4_.rect,new Point());
         }
         var _loc3_:_SafeCls_6139 = param1.findChildByName("selected") as _SafeCls_6139;
         _loc3_.bitmap = _SafeStr_2590.getButtonImage("badge_part_picker");
         if(param2.partIndex == _SafeStr_6744.partIndex)
         {
            _loc3_.visible = true;
            _SafeStr_7340 = _loc3_;
         }
         else
         {
            _loc3_.visible = false;
         }
      }
      
      private function onPartMouseEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:_SafeCls_5986 = null;
         if(param1.type == "WME_OVER")
         {
            if(_SafeStr_6660 != param2)
            {
               if(_SafeStr_6660 != null)
               {
                  var _loc3_:_SafeCls_6057 = _SafeStr_6660.findChildByName("background") as _SafeCls_6057;
               }
               _SafeStr_6660 = param2 as _SafeCls_5986;
               if(_SafeStr_6660 != null)
               {
                  _loc3_ = _SafeStr_6660.findChildByName("background") as _SafeCls_6057;
                  _SafeStr_6744.partIndex = getSelectedPartIndex();
                  _SafeStr_6747.onPartHover(this);
               }
            }
         }
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_7340 != null)
            {
               _SafeStr_7340.visible = false;
            }
            _loc4_ = param2 as _SafeCls_5986;
            if(_loc4_ != null)
            {
               _SafeStr_7340 = _loc4_.findChildByName("selected") as _SafeCls_6139;
               _SafeStr_7340.visible = true;
            }
            _SafeStr_6747.onPartSelected(this);
         }
      }
      
      public function getPartItemImage(param1:BadgeLayerOptions) : BitmapData
      {
         if(param1 == null || param1.partIndex < 0)
         {
            return null;
         }
         if(param1.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            if(_SafeStr_7062 != null && param1.partIndex < _SafeStr_7062.length)
            {
               return _SafeStr_7062[param1.partIndex].getComposite(param1);
            }
         }
         else if(_SafeStr_6971 != null && param1.partIndex + 1 < _SafeStr_6971.length)
         {
            return _SafeStr_6971[param1.partIndex + 1].getComposite(param1);
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2004 = "_-I24"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_6660 = "_-jt"
 * @identifier _SafeStr_6744 = "_-A2f"
 * @identifier _SafeStr_6747 = "_-G1r"
 * @identifier _SafeStr_6971 = "_-L1O"
 * @identifier _SafeStr_7062 = "_-J2Z"
 * @identifier _SafeStr_7340 = "_-qf"
 */
