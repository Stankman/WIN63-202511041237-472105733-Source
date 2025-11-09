package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDimmerStateUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDimmerUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetDimmerUpdateEventPresetItem;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDimmerChangeStateMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDimmerPreviewMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetDimmerSavePresetMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class DimmerFurniWidget extends RoomWidgetBase
   {
      
      private static const AVAILABLE_COLORS:Array = new Array(7665141,21495,15161822,15353138,15923281,8581961,0);
      
      private static const _SafeStr_9008:Array = new Array(76,76);
      
      private var _SafeStr_6543:DimmerView;
      
      private var _SafeStr_2325:Array;
      
      private var _SafeStr_8020:int;
      
      private var _SafeStr_10012:int;
      
      private var _SafeStr_2762:int;
      
      private var _color:uint = 16777215;
      
      private var _SafeStr_8616:uint = 255;
      
      private var _SafeStr_2515:int;
      
      private var _SafeStr_3728:Boolean;
      
      public function DimmerFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get isOn() : Boolean
      {
         return _SafeStr_3728;
      }
      
      public function get presets() : Array
      {
         return _SafeStr_2325;
      }
      
      public function get colors() : Array
      {
         return AVAILABLE_COLORS;
      }
      
      public function get minLights() : Array
      {
         return _SafeStr_9008;
      }
      
      public function get selectedPresetIndex() : int
      {
         return _SafeStr_8020;
      }
      
      public function set selectedPresetIndex(param1:int) : void
      {
         _SafeStr_8020 = param1;
      }
      
      override public function dispose() : void
      {
         disposeInterface();
         _SafeStr_2325 = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWDUE_PRESETS",onPresets);
         param1.addEventListener("RWDUE_HIDE",onHide);
         param1.addEventListener("RWDSUE_DIMMER_STATE",onDimmerState);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWDUE_PRESETS",onPresets);
         param1.removeEventListener("RWDUE_HIDE",onHide);
         param1.removeEventListener("RWDSUE_DIMMER_STATE",onDimmerState);
      }
      
      private function onPresets(param1:RoomWidgetDimmerUpdateEvent) : void
      {
         _SafeStr_2515 = param1.itemId;
         _SafeStr_3728 = param1.isOn;
         _SafeStr_8020 = param1.selectedPresetId - 1;
         _SafeStr_2325 = [];
         var _loc3_:int = 0;
         while(0 < param1.presets.length)
         {
            var _loc4_:RoomWidgetDimmerUpdateEventPresetItem = param1.presets[0];
            var _loc2_:DimmerFurniWidgetPresetItem = new DimmerFurniWidgetPresetItem(null.id,null.type,null.color,null.light);
            _SafeStr_2325.push(null);
            _loc3_++;
         }
         showInterface();
      }
      
      private function onHide(param1:RoomWidgetDimmerUpdateEvent) : void
      {
         if(_SafeStr_2515 == param1.itemId)
         {
            disposeInterface();
         }
      }
      
      private function disposeInterface() : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      private function onDimmerState(param1:RoomWidgetDimmerStateUpdateEvent) : void
      {
         var _loc2_:RoomWidgetDimmerPreviewMessage = null;
         if(param1 == null)
         {
            return;
         }
         if(param1.state > 0)
         {
            _SafeStr_10012 = param1.objectId;
         }
         if(_SafeStr_10012 == param1.objectId)
         {
            _SafeStr_2762 = param1.effectId;
            _color = param1.color;
            _SafeStr_8616 = param1.brightness;
         }
         if(_SafeStr_2515 == param1.objectId)
         {
            _SafeStr_3728 = param1.state > 0;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.update();
         }
         if(!validateBrightness(_SafeStr_8616,_SafeStr_2762))
         {
            return;
         }
         _loc2_ = new RoomWidgetDimmerPreviewMessage(_color,_SafeStr_8616,_SafeStr_2762 == 2);
         messageListener.processWidgetMessage(_loc2_);
      }
      
      private function showInterface() : void
      {
         if(_SafeStr_6543 == null)
         {
            _SafeStr_6543 = new DimmerView(this);
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.showInterface();
         }
      }
      
      public function storeCurrentSetting(param1:Boolean) : void
      {
         var _loc6_:RoomWidgetDimmerSavePresetMessage = null;
         if(!_SafeStr_3728)
         {
            return;
         }
         if(messageListener == null)
         {
            return;
         }
         var _loc7_:int = _SafeStr_8020 + 1;
         if(_SafeStr_2325 == null || _loc7_ < 0 || _loc7_ > _SafeStr_2325.length)
         {
            return;
         }
         var _loc5_:int = _SafeStr_6543.selectedType;
         var _loc4_:uint = uint(colors[_SafeStr_6543.selectedColorIndex]);
         var _loc3_:int = _SafeStr_6543.selectedBrightness;
         var _loc2_:DimmerFurniWidgetPresetItem = _SafeStr_2325[_SafeStr_8020] as DimmerFurniWidgetPresetItem;
         if(_loc2_ != null && _loc2_.type == _loc5_ && _loc2_.color == _loc4_ && _loc2_.light == _loc3_ && !param1)
         {
            return;
         }
         _loc2_.type = _loc5_;
         _loc2_.color = _loc4_;
         _loc2_.light = _loc3_;
         if(!validateBrightness(_loc3_,_loc5_))
         {
            return;
         }
         _loc6_ = new RoomWidgetDimmerSavePresetMessage(_loc7_,_loc5_,_loc4_,_loc3_,param1,_SafeStr_2515);
         messageListener.processWidgetMessage(_loc6_);
      }
      
      public function previewCurrentSetting() : void
      {
         var _loc1_:RoomWidgetDimmerPreviewMessage = null;
         if(!_SafeStr_3728)
         {
            return;
         }
         if(messageListener == null)
         {
            return;
         }
         if(!validateBrightness(_SafeStr_6543.selectedBrightness,_SafeStr_6543.selectedType))
         {
            return;
         }
         _loc1_ = new RoomWidgetDimmerPreviewMessage(colors[_SafeStr_6543.selectedColorIndex],_SafeStr_6543.selectedBrightness,_SafeStr_6543.selectedType == 2);
         messageListener.processWidgetMessage(_loc1_);
      }
      
      public function changeRoomDimmerState() : void
      {
         var _loc1_:RoomWidgetDimmerChangeStateMessage = null;
         if(messageListener != null)
         {
            _loc1_ = new RoomWidgetDimmerChangeStateMessage(_SafeStr_2515);
            messageListener.processWidgetMessage(_loc1_);
         }
      }
      
      public function removePreview() : void
      {
         var _loc1_:RoomWidgetDimmerPreviewMessage = null;
         if(messageListener == null)
         {
            return;
         }
         if(!validateBrightness(_SafeStr_8616,_SafeStr_2762))
         {
            return;
         }
         _loc1_ = new RoomWidgetDimmerPreviewMessage(_color,_SafeStr_8616,_SafeStr_2762 == 2);
         messageListener.processWidgetMessage(_loc1_);
      }
      
      private function validateBrightness(param1:uint, param2:int) : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeStr_2325 = "_-Y1y"
 * @identifier _SafeStr_2515 = "_-JT"
 * @identifier _SafeStr_2762 = "_-71E"
 * @identifier _SafeStr_3728 = "_-v1s"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8020 = "_-wI"
 * @identifier _SafeStr_8616 = "_-1W"
 * @identifier _SafeStr_9008 = "_-pq"
 * @identifier _SafeStr_10012 = "_-VB"
 */
