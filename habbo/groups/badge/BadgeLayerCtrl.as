package com.sulake.habbo.groups.badge
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.groups.ColorGridCtrl;
   import com.sulake.habbo.groups.HabboGroupsManager;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BadgeLayerCtrl
   {
      
      public static var BASE_LAYER_INDEX:int = 0;
      
      public static var PARENT_CONTAINER_NAME:String = "part_edit_list";
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _SafeStr_6747:BadgeEditorCtrl;
      
      private var _SafeStr_8289:int = 0;
      
      private var _SafeStr_6744:BadgeLayerOptions;
      
      private var _SafeStr_7210:_SafeCls_5986;
      
      private var _SafeStr_7701:ColorGridCtrl;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_10046:BitmapData;
      
      private var _SafeStr_7897:_SafeCls_6139;
      
      private var _SafeStr_8734:_SafeCls_5973;
      
      private var _SafeStr_8675:_SafeCls_5986;
      
      private var _SafeStr_7620:_SafeCls_6139;
      
      private var _SafeStr_8238:_SafeCls_6139;
      
      public function BadgeLayerCtrl(param1:HabboGroupsManager, param2:BadgeEditorCtrl, param3:int)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_6747 = param2;
         _SafeStr_8289 = param3;
         _SafeStr_6744 = new BadgeLayerOptions();
         _SafeStr_6744.layerIndex = param3;
         _SafeStr_10046 = _SafeStr_2590.getButtonImage("badge_part_add");
      }
      
      public function createWindow() : void
      {
         if(_SafeStr_7210 != null)
         {
            return;
         }
         var _loc1_:IItemListWindow = _SafeStr_6747.partEditContainer.findChildByName(PARENT_CONTAINER_NAME) as IItemListWindow;
         _SafeStr_7210 = _SafeStr_2590.getXmlWindow("badge_layer") as _SafeCls_5986;
         var _loc2_:_SafeCls_5986 = _SafeStr_7210.findChildByName("preview_container") as _SafeCls_5986;
         _SafeStr_7897 = _loc2_.findChildByName("part_preview") as _SafeCls_6139;
         _SafeStr_7897.bitmap = _SafeStr_2590.getButtonImage("badge_part_add");
         _SafeStr_8734 = _loc2_.findChildByName("part_button") as _SafeCls_5973;
         _SafeStr_8734.procedure = onPartPreviewButtonClick;
         _SafeStr_8675 = _SafeStr_7210.findChildByName("position_container") as _SafeCls_5986;
         _SafeStr_7620 = _SafeStr_8675.findChildByName("position_picker") as _SafeCls_6139;
         _SafeStr_7620.bitmap = _SafeStr_2590.getButtonImage("position_picker");
         _SafeStr_8238 = _SafeStr_8675.findChildByName("position_grid") as _SafeCls_6139;
         _SafeStr_8238.bitmap = _SafeStr_2590.getButtonImage("position_grid");
         if(_SafeStr_8289 == 0)
         {
            _SafeStr_8238.visible = false;
            _SafeStr_7620.visible = false;
         }
         else
         {
            _SafeStr_8238.procedure = onPositionGridClick;
         }
         _SafeStr_7701 = new ColorGridCtrl(_SafeStr_2590,onColorSelected);
         _SafeStr_7701.createAndAttach(_SafeStr_7210,"color_selector",_SafeStr_2590.guildEditorData.badgeColors);
         if(_SafeStr_6744.layerIndex == BASE_LAYER_INDEX)
         {
            _loc1_.addListItem(_SafeStr_7210);
         }
         else
         {
            _loc1_.addListItemAt(_SafeStr_7210,0);
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_7701)
            {
               _SafeStr_7701.dispose();
               _SafeStr_7701 = null;
            }
            if(_SafeStr_7210)
            {
               _SafeStr_7210.dispose();
               _SafeStr_7210 = null;
            }
            _SafeStr_7897 = null;
            _SafeStr_8734 = null;
            _SafeStr_8675 = null;
            _SafeStr_7620 = null;
            _SafeStr_8238 = null;
            _SafeStr_2590 = null;
            _disposed = true;
         }
      }
      
      public function setLayerOptions(param1:BadgeLayerOptions) : void
      {
         if(param1.layerIndex != _SafeStr_6744.layerIndex)
         {
            throw new Error("Tried to set layer option with invalid layerIndex value");
         }
         var _loc3_:BadgeLayerOptions = _SafeStr_6744;
         _SafeStr_6744 = param1.clone();
         if(!_SafeStr_6744.isGridEqual(_loc3_))
         {
            updatePositionPicker(false);
            var _loc2_:Boolean = true;
         }
         if(_loc3_.colorIndex != _SafeStr_6744.colorIndex)
         {
            _SafeStr_7701.setSelectedColorIndex(_SafeStr_6744.colorIndex,false);
            _SafeStr_6744.colorIndex = _SafeStr_7701.selectedColorIndex;
            _loc2_ = true;
         }
         if(_loc3_.partIndex != _SafeStr_6744.partIndex)
         {
            updateSelectedPart();
         }
      }
      
      public function get layerOptions() : BadgeLayerOptions
      {
         return _SafeStr_6744;
      }
      
      public function updateSelectedPart() : void
      {
         var _loc1_:BitmapData = null;
         if(_SafeStr_6747.badgeSelectPartCtrl)
         {
            _loc1_ = _SafeStr_6747.badgeSelectPartCtrl.getPartItemImage(layerOptions);
         }
         if(_loc1_ == null)
         {
            _loc1_ = _SafeStr_10046;
         }
         _SafeStr_7897.bitmap.dispose();
         _SafeStr_7897.bitmap = new BitmapData(_loc1_.width,_loc1_.height);
         _SafeStr_7897.bitmap.copyPixels(_loc1_,_loc1_.rect,new Point());
         _SafeStr_6747.onPartChanged(this);
      }
      
      private function updatePositionPicker(param1:Boolean = true) : void
      {
         _SafeStr_7620.x = _SafeStr_6744.gridX * 14 + 1;
         _SafeStr_7620.y = _SafeStr_6744.gridY * 14 + 1;
         if(param1)
         {
            updateSelectedPart();
         }
      }
      
      private function onPositionGridClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK" || !_SafeStr_7620)
         {
            return;
         }
         var _loc3_:WindowMouseEvent = param1 as WindowMouseEvent;
         _SafeStr_6744.gridX = Math.min(2,Math.max(0,Math.floor(_loc3_.localX / 14)));
         _SafeStr_6744.gridY = Math.min(2,Math.max(0,Math.floor(_loc3_.localY / 14)));
         updatePositionPicker();
      }
      
      private function onPartPreviewButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_6747.onShowSelectPart(this);
      }
      
      public function onColorSelected(param1:ColorGridCtrl) : void
      {
         if(_SafeStr_6744.colorIndex != param1.selectedColorIndex)
         {
            _SafeStr_6744.colorIndex = param1.selectedColorIndex;
            updateSelectedPart();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_6744 = "_-A2f"
 * @identifier _SafeStr_6747 = "_-G1r"
 * @identifier _SafeStr_7210 = "_-Wl"
 * @identifier _SafeStr_7620 = "_-V1M"
 * @identifier _SafeStr_7701 = "_-7m"
 * @identifier _SafeStr_7897 = "_-N1e"
 * @identifier _SafeStr_8238 = "_-U1V"
 * @identifier _SafeStr_8289 = "_-je"
 * @identifier _SafeStr_8675 = "_-32L"
 * @identifier _SafeStr_8734 = "_-BL"
 * @identifier _SafeStr_10046 = "_-G2U"
 */
