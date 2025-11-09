package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.room.IRoomAreaSelectionManager;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   
   public class InArea extends DefaultSelectorType
   {
      
      private var _SafeStr_6578:HabboUserDefinedRoomEvents;
      
      private var _cont:_SafeCls_5986;
      
      private var _SafeStr_7260:IRoomAreaSelectionManager;
      
      private var _SafeStr_2979:int;
      
      private var _SafeStr_3151:int;
      
      private var _width:int;
      
      private var _SafeStr_2160:int;
      
      private var _SafeStr_7172:Boolean = false;
      
      public function InArea()
      {
         super();
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _SafeStr_6578 = param3;
         _cont = param1;
         _SafeStr_7260 = _SafeStr_6578.roomEngine.areaSelectionManager;
         Util.setProcDirectly(getSelectButton(),onSelect);
         Util.setProcDirectly(getClearButton(),onClear);
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         if(!_SafeStr_7172)
         {
            _SafeStr_7172 = _SafeStr_7260.activate(onAreaSelected,"highlight_brighten");
         }
         _SafeStr_2979 = param1.intParams[0];
         _SafeStr_3151 = param1.intParams[1];
         _width = param1.intParams[2];
         _SafeStr_2160 = param1.intParams[3];
         if(_SafeStr_7172)
         {
            _SafeStr_7260.setHighlight(_SafeStr_2979,_SafeStr_3151,_width,_SafeStr_2160);
            getSelectButton().enable();
            getClearButton().enable();
         }
         else
         {
            getSelectButton().disable();
            getClearButton().disable();
         }
      }
      
      override public function onEditEnd() : void
      {
         super.onEditEnd();
         if(_SafeStr_7172)
         {
            _SafeStr_7260.deactivate();
            _SafeStr_7172 = false;
         }
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_2979);
         _loc1_.push(_SafeStr_3151);
         _loc1_.push(_width);
         _loc1_.push(_SafeStr_2160);
         return _loc1_;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getSelectButton() : _SafeCls_5973
      {
         return _cont.findChildByName("select_button") as _SafeCls_5973;
      }
      
      private function getClearButton() : _SafeCls_5973
      {
         return _cont.findChildByName("clear_button") as _SafeCls_5973;
      }
      
      private function onSelect(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         getSelectButton().disable();
         _SafeStr_7260.startSelecting();
      }
      
      private function onClear(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_7260.clearHighlight();
      }
      
      private function onAreaSelected(param1:int, param2:int, param3:int, param4:int) : void
      {
         getSelectButton().enable();
         _SafeStr_2979 = param1;
         _SafeStr_3151 = param2;
         _width = param3;
         _SafeStr_2160 = param4;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2160 = "_-O1k"
 * @identifier _SafeStr_2979 = "_-tF"
 * @identifier _SafeStr_3151 = "_-t9"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_7172 = "_-M1V"
 * @identifier _SafeStr_7260 = "_-T1s"
 */
