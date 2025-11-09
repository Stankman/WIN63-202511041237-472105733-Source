package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_6156;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_6191;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.IconButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.MiniAssetIconButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SourceTypeSelectorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.AbstractSectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class InputSourceSection extends AbstractSectionPreset implements _SafeCls_6191
   {
      
      private var _preset:WiredUIPreset;
      
      private var _listPreset:SimpleListViewPreset;
      
      private var _textPreset:TextPreset;
      
      private var _picker:WiredInputSourcePicker;
      
      private var _SafeStr_8578:IconButtonPreset;
      
      private var _SafeStr_8395:IconButtonPreset;
      
      private var _furniPicking1Button:MiniAssetIconButtonPreset = null;
      
      private var _furniPicking2Button:MiniAssetIconButtonPreset = null;
      
      public function InputSourceSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:int, param6:int, param7:Array, param8:Boolean = false, param9:Boolean = false)
      {
         var param:SectionParam;
         var roomEvents:HabboUserDefinedRoomEvents = param1;
         var presetManager:PresetManager = param2;
         var wiredStyle:WiredStyle = param3;
         var title:String = param4;
         var sourceType:int = param5;
         var id:int = param6;
         var sourceOptionIds:Array = param7;
         var hasCustomTypePicker:Boolean = param8;
         var dualFurniPickingMode:Boolean = param9;
         super(roomEvents,presetManager,wiredStyle);
         _picker = new WiredInputSourcePicker(roomEvents,sourceType,id);
         _SafeStr_8578 = presetManager.createIconButtonPreset("left",function():void
         {
            _picker.onChangeInputSource(false);
            updateUI();
         });
         _textPreset = presetManager.createText("",new TextParam(1,false,0,false,"center"));
         _SafeStr_8395 = presetManager.createIconButtonPreset("right",function():void
         {
            _picker.onChangeInputSource(true);
            updateUI();
         });
         _listPreset = presetManager.createSimpleListView(false,[_SafeStr_8578,_textPreset,_SafeStr_8395],true);
         _listPreset.minHeight = wiredStyle.inputSourceListMinHeight;
         _listPreset.spacing = wiredStyle.LRContainerSpacing;
         _preset = presetManager.createPaddedContainerPreset(_listPreset,wiredStyle.LRContainerMargin,wiredStyle.LRContainerTopBottomPadding,wiredStyle.LRContainerMargin,wiredStyle.LRContainerTopBottomPadding);
         param = null;
         if(sourceType == WiredInputSourcePicker.MERGED_SOURCE && !hasCustomTypePicker)
         {
            param = new SectionParam(new SourceTypeSelectorParam(sourceOptionIds,this));
         }
         if(dualFurniPickingMode)
         {
            if(param == null)
            {
               param = new SectionParam();
            }
            _furniPicking1Button = presetManager.createMiniAssetIconButtonPreset("furni_picks_1","${wiredfurni.params.furni_picking.tooltip}",onFurniPicks1Clicked);
            _furniPicking2Button = presetManager.createMiniAssetIconButtonPreset("furni_picks_2","${wiredfurni.params.furni_picking.tooltip}",onFurniPicks2Clicked);
            param.addHeaderOption(_furniPicking1Button);
            param.addHeaderOption(_furniPicking2Button);
         }
         initializeSection(title,_preset,param);
      }
      
      private function onFurniPicks1Clicked() : void
      {
         _roomEvents.wiredCtrl.activeFurniPicks = 1;
      }
      
      private function onFurniPicks2Clicked() : void
      {
         _roomEvents.wiredCtrl.activeFurniPicks = 2;
      }
      
      public function activeFurniPicksChanged() : void
      {
         if(_furniPicking1Button != null && _furniPicking1Button.visible)
         {
            _furniPicking1Button.selected = _roomEvents.wiredCtrl.activeFurniPicks == 1;
         }
         else if(_furniPicking2Button != null && _furniPicking2Button.visible)
         {
            _furniPicking2Button.selected = _roomEvents.wiredCtrl.activeFurniPicks == 2;
         }
      }
      
      public function refresh(param1:_SafeCls_1978, param2:_SafeCls_6156) : void
      {
         _picker.refreshContainer(param1,param2);
         updateUI();
      }
      
      public function updateUI() : void
      {
         disabled = _picker.disabled;
         _SafeStr_8578.disabled = _picker.isButtonsDisabled;
         _SafeStr_8395.disabled = _picker.isButtonsDisabled;
         _textPreset.text = _picker.selectedText;
         if(_furniPicking1Button != null && _furniPicking2Button != null)
         {
            switch(_picker.stuffPickingSpecialMode)
            {
               case WiredInputSourcePicker.STUFF_PICKING_MODE_1:
                  _furniPicking1Button.visible = true;
                  _furniPicking2Button.visible = false;
                  _furniPicking1Button.selected = _roomEvents.wiredCtrl.activeFurniPicks == 1;
                  break;
               case WiredInputSourcePicker.STUFF_PICKING_MODE_2:
                  _furniPicking1Button.visible = false;
                  _furniPicking2Button.visible = true;
                  _furniPicking2Button.selected = _roomEvents.wiredCtrl.activeFurniPicks == 2;
                  break;
               default:
                  _furniPicking1Button.visible = false;
                  _furniPicking2Button.visible = false;
            }
         }
         _SafeStr_7168.refreshAlignments();
      }
      
      public function get baseSourceType() : int
      {
         return _picker.sourceType;
      }
      
      public function get id() : int
      {
         return _picker.id;
      }
      
      public function set sourceType(param1:int) : void
      {
         _picker.sourceType = param1;
         var _loc2_:SourceTypeSelectorPreset = _SafeStr_7168.getSourceTypeSelector();
         if(_loc2_ != null)
         {
            _loc2_.select(param1);
         }
         updateUI();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _preset = null;
         _listPreset = null;
         _textPreset = null;
         _picker.dispose();
         _picker = null;
         _SafeStr_8578 = null;
         _SafeStr_8395 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafeStr_7168 = "_-MB"
 * @identifier _SafeStr_8395 = "_-Si"
 * @identifier _SafeStr_8578 = "_-s1g"
 */
