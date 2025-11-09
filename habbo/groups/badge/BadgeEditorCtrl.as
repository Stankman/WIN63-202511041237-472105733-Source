package com.sulake.habbo.groups.badge
{
   import _SafePkg_162._SafeCls_1973;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.groups.*;
   import com.sulake.habbo.groups.events.HabboGroupsEditorData;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeEditorCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_8877:_SafeCls_5986;
      
      private var _SafeStr_7409:Array;
      
      private var _SafeStr_7162:BadgeSelectPartCtrl;
      
      private var _disposed:Boolean = false;
      
      private var _layers:Vector.<BadgeLayerCtrl>;
      
      private var _SafeStr_7206:BadgeLayerOptions;
      
      private var _SafeStr_6885:_SafeCls_5986;
      
      private var _SafeStr_8285:IItemGridWindow;
      
      private var _SafeStr_7218:_SafeCls_5986;
      
      private var _SafeStr_6943:Vector.<_SafeCls_6139>;
      
      public function BadgeEditorCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_2590.events.addEventListener("HGE_EDIT_INFO",onHabboGroupsEditorData);
         _SafeStr_7162 = new BadgeSelectPartCtrl(_SafeStr_2590,this);
         _layers = new Vector.<BadgeLayerCtrl>();
         _layers.push(new BadgeLayerCtrl(_SafeStr_2590,this,0));
         _layers.push(new BadgeLayerCtrl(_SafeStr_2590,this,1));
         _layers.push(new BadgeLayerCtrl(_SafeStr_2590,this,2));
         _layers.push(new BadgeLayerCtrl(_SafeStr_2590,this,3));
         _layers.push(new BadgeLayerCtrl(_SafeStr_2590,this,4));
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get partEditContainer() : _SafeCls_5986
      {
         return _SafeStr_7218;
      }
      
      public function get partSelectContainer() : _SafeCls_5986
      {
         return _SafeStr_6885;
      }
      
      public function get partSelectGrid() : IItemGridWindow
      {
         return _SafeStr_8285;
      }
      
      public function get currentLayerOptions() : BadgeLayerOptions
      {
         return _SafeStr_7206;
      }
      
      public function get badgeSelectPartCtrl() : BadgeSelectPartCtrl
      {
         return _SafeStr_7162;
      }
      
      public function get isIntialized() : Boolean
      {
         return _window != null && _SafeStr_7409 != null;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_layers)
            {
               for each(var _loc1_ in _layers)
               {
                  _loc1_.dispose();
               }
               _layers = null;
            }
            if(_SafeStr_7162)
            {
               _SafeStr_7162.dispose();
               _SafeStr_7162 = null;
            }
            if(_SafeStr_6885)
            {
               _SafeStr_6885.dispose();
               _SafeStr_6885 = null;
            }
            if(_SafeStr_8285)
            {
               _SafeStr_8285.dispose();
               _SafeStr_8285 = null;
            }
            if(_SafeStr_7218)
            {
               _SafeStr_7218.dispose();
               _SafeStr_7218 = null;
            }
            if(_SafeStr_6943)
            {
               for each(var _loc2_ in _SafeStr_6943)
               {
                  _loc2_.dispose();
               }
               _SafeStr_6943 = null;
            }
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _SafeStr_7409 = null;
            _SafeStr_7206 = null;
            _window = null;
            _SafeStr_2590 = null;
            _disposed = true;
         }
      }
      
      public function onHabboGroupsEditorData(param1:HabboGroupsEditorData) : void
      {
         _SafeStr_7162.loadData();
         createWindow(null,null);
      }
      
      public function createWindow(param1:_SafeCls_5986, param2:Array) : void
      {
         if(_window != null || _disposed)
         {
            return;
         }
         if(param1 != null)
         {
            _SafeStr_8877 = param1;
         }
         if(param2 != null)
         {
            _SafeStr_7409 = param2;
         }
         if(_SafeStr_8877 == null || _SafeStr_7409 == null || _SafeStr_2590 == null || _SafeStr_2590.guildEditorData == null)
         {
            return;
         }
         _window = _SafeStr_2590.getXmlWindow("badge_editor") as _SafeCls_5986;
         var _loc4_:_SafeCls_5986 = _window.findChildByName("guild_badge") as _SafeCls_5986;
         _SafeStr_6943 = new Vector.<_SafeCls_6139>();
         _SafeStr_6943.push(_loc4_.findChildByName("layer_0") as _SafeCls_6139);
         _SafeStr_6943.push(_loc4_.findChildByName("layer_1") as _SafeCls_6139);
         _SafeStr_6943.push(_loc4_.findChildByName("layer_2") as _SafeCls_6139);
         _SafeStr_6943.push(_loc4_.findChildByName("layer_3") as _SafeCls_6139);
         _SafeStr_6943.push(_loc4_.findChildByName("layer_4") as _SafeCls_6139);
         _SafeStr_7218 = _window.findChildByName("part_edit") as _SafeCls_5986;
         _SafeStr_6885 = _window.findChildByName("part_select") as _SafeCls_5986;
         _SafeStr_6885.visible = false;
         _SafeStr_8285 = _SafeStr_6885.findChildByName("part_select_grid") as IItemGridWindow;
         var _loc3_:int = 0;
         while(0 < _layers.length)
         {
            _layers[0].createWindow();
            _loc3_++;
         }
         resetLayerOptions(_SafeStr_7409);
         _SafeStr_8877.addChild(_window);
      }
      
      public function resetLayerOptions(param1:Array) : void
      {
         if(!this.isIntialized)
         {
            return;
         }
         if(_SafeStr_6885.visible)
         {
            _SafeStr_6885.visible = false;
            _SafeStr_7218.visible = true;
         }
         _SafeStr_7409 = param1;
         _SafeStr_7206 = null;
         _SafeStr_7218.visible = true;
         _SafeStr_6885.visible = false;
         _SafeStr_7162.loadData();
         var _loc2_:int = 0;
         while(0 < _layers.length)
         {
            _layers[0].setLayerOptions(createLayerOption(0));
            _layers[0].updateSelectedPart();
            _loc2_++;
         }
      }
      
      private function createLayerOption(param1:int) : BadgeLayerOptions
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1973 = _SafeStr_7409[param1] as _SafeCls_1973;
         var _loc4_:BadgeLayerOptions = new BadgeLayerOptions();
         _loc4_.layerIndex = param1;
         _loc4_.colorIndex = 0;
         _loc4_.setGrid(_loc2_.position);
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2590.guildEditorData.badgeColors.length)
         {
            if(_SafeStr_2590.guildEditorData.badgeColors[_loc3_].id == _loc2_.colorId)
            {
               _loc4_.colorIndex = _loc3_;
               break;
            }
            _loc3_++;
         }
         if(param1 == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_2590.guildEditorData.baseParts.length)
            {
               if(_SafeStr_2590.guildEditorData.baseParts[_loc3_].id == _loc2_.partId)
               {
                  _loc4_.partIndex = _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_2590.guildEditorData.layerParts.length)
            {
               if(_SafeStr_2590.guildEditorData.layerParts[_loc3_].id == _loc2_.partId)
               {
                  _loc4_.partIndex = _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         return _loc4_;
      }
      
      public function onPartSelected(param1:BadgeSelectPartCtrl) : void
      {
         _SafeStr_7206.partIndex = param1.getSelectedPartIndex();
         _layers[_SafeStr_7206.layerIndex].setLayerOptions(currentLayerOptions);
         _SafeStr_7218.visible = true;
         _SafeStr_6885.visible = false;
      }
      
      public function onPartHover(param1:BadgeSelectPartCtrl) : void
      {
         updatePreviewImage(param1.layerOptions);
      }
      
      public function onPartChanged(param1:BadgeLayerCtrl) : void
      {
         updatePreviewImage(param1.layerOptions);
      }
      
      public function updatePreviewImage(param1:BadgeLayerOptions) : void
      {
         var _loc2_:BitmapData = _SafeStr_7162.getPartItemImage(param1);
         if(_loc2_ != null)
         {
            _SafeStr_6943[param1.layerIndex].bitmap = _loc2_.clone();
            _SafeStr_6943[param1.layerIndex].visible = true;
         }
         else
         {
            _SafeStr_6943[param1.layerIndex].visible = false;
         }
      }
      
      public function onShowSelectPart(param1:BadgeLayerCtrl) : void
      {
         var _loc2_:BadgeLayerOptions = _SafeStr_7206;
         _SafeStr_7206 = param1.layerOptions.clone();
         if(!param1.layerOptions.equalVisuals(_loc2_))
         {
            _SafeStr_7162.updateGrid();
         }
         else
         {
            _SafeStr_7162.layerOptions = _SafeStr_7206.clone();
         }
         _SafeStr_7218.visible = false;
         _SafeStr_6885.visible = true;
      }
      
      public function onViewChange() : void
      {
         if(isIntialized && Boolean(_SafeStr_6885.visible))
         {
            updatePreviewImage(_SafeStr_7206);
            _SafeStr_7218.visible = true;
            _SafeStr_6885.visible = false;
         }
      }
      
      public function getBadgeSettings() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         for each(var _loc4_ in _layers)
         {
            _loc2_ = getLayerPartId(_loc4_.layerOptions);
            if(_loc2_ >= 0)
            {
               var _loc3_:int = getLayerColorId(_loc4_.layerOptions);
               _loc1_.push(_loc2_);
               _loc1_.push(0);
               _loc1_.push(_loc4_.layerOptions.position);
            }
         }
         return _loc1_;
      }
      
      public function get primaryColorIndex() : int
      {
         if(_layers == null)
         {
            return 0;
         }
         var _loc1_:int = 0;
         for each(var _loc2_ in _layers)
         {
            if(!(getLayerPartId(_loc2_.layerOptions) < 0 || getLayerColorId(_loc2_.layerOptions) < 0))
            {
               _loc1_ = _loc2_.layerOptions.colorIndex;
            }
         }
         return _loc1_;
      }
      
      public function get secondaryColorIndex() : int
      {
         if(_layers != null)
         {
            return _layers[0].layerOptions.colorIndex;
         }
         return 0;
      }
      
      public function getBadgeBitmap() : BitmapData
      {
         var _loc1_:BitmapData = new BitmapData(BadgeEditorPartItem.IMAGE_WIDTH,BadgeEditorPartItem.IMAGE_HEIGHT,true,15329761);
         for each(var _loc2_ in _SafeStr_6943)
         {
            if(_loc2_.visible)
            {
               _loc1_.copyPixels(_loc2_.bitmap,_loc1_.rect,new Point(),null,null,true);
            }
         }
         return _loc1_;
      }
      
      private function getLayerPartId(param1:BadgeLayerOptions) : int
      {
         if(param1.partIndex < 0)
         {
            return -1;
         }
         if(param1.layerIndex == BadgeLayerCtrl.BASE_LAYER_INDEX)
         {
            if(param1.partIndex >= _SafeStr_2590.guildEditorData.baseParts.length)
            {
               return -1;
            }
            return _SafeStr_2590.guildEditorData.baseParts[param1.partIndex].id;
         }
         if(param1.partIndex >= _SafeStr_2590.guildEditorData.layerParts.length)
         {
            return -1;
         }
         return _SafeStr_2590.guildEditorData.layerParts[param1.partIndex].id;
      }
      
      private function getLayerColorId(param1:BadgeLayerOptions) : int
      {
         if(param1.colorIndex < 0 || param1.colorIndex >= _SafeStr_2590.guildEditorData.badgeColors.length)
         {
            return -1;
         }
         return _SafeStr_2590.guildEditorData.badgeColors[param1.colorIndex].id;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1973 = "_-bg"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_6885 = "_-917"
 * @identifier _SafeStr_6943 = "_-b1W"
 * @identifier _SafeStr_7162 = "_-82x"
 * @identifier _SafeStr_7206 = "_-B2Q"
 * @identifier _SafeStr_7218 = "_-F11"
 * @identifier _SafeStr_7409 = "_-cA"
 * @identifier _SafeStr_8285 = "_-52G"
 * @identifier _SafeStr_8877 = "_-A1a"
 */
