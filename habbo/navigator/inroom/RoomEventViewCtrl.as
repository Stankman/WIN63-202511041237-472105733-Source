package com.sulake.habbo.navigator.inroom
{
   import _SafePkg_481._SafeCls_480;
   import _SafePkg_1342._SafeCls_1341;
   import _SafePkg_174._SafeCls_2000;
   import _SafePkg_156._SafeCls_186;
   import _SafePkg_156._SafeCls_1139;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.TextFieldManager;
   import com.sulake.habbo.navigator._SafeCls_4297;
   
   public class RoomEventViewCtrl implements _SafeCls_47
   {
      
      private var _navigator:_SafeCls_4297;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_7146:TextFieldManager;
      
      private var _SafeStr_7351:TextFieldManager;
      
      public function RoomEventViewCtrl(param1:_SafeCls_4297)
      {
         super();
         _navigator = param1;
      }
      
      public function dispose() : void
      {
         _navigator = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_7146 = null;
         _SafeStr_7351 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function show() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            _window.visible = false;
            return;
         }
         prepareWindow();
         clearErrors();
         var _loc1_:_SafeCls_2000 = _navigator.data.roomEventData;
         if(_loc1_ == null)
         {
            createEvent();
         }
         else
         {
            editEvent(_loc1_);
         }
         _window.visible = true;
         _window.activate();
      }
      
      private function editEvent(param1:_SafeCls_2000) : void
      {
         _window.caption = _navigator.getText("navigator.eventsettings.editcaption");
         _SafeStr_7146.setText(param1.eventName);
         _SafeStr_7351.setText(param1.eventDescription);
      }
      
      private function createEvent() : void
      {
         _window.caption = _navigator.getText("navigator.createevent");
         _SafeStr_7351.goBackToInitialState();
         _SafeStr_7146.goBackToInitialState();
      }
      
      private function getInput(param1:String) : ITextFieldWindow
      {
         return ITextFieldWindow(_window.findChildByName(param1));
      }
      
      private function onClose(param1:_SafeCls_5966) : void
      {
         close();
      }
      
      private function save() : void
      {
         var _loc1_:int = _navigator.data.roomEventData.adId;
         var _loc3_:String = _SafeStr_7146.getText();
         var _loc2_:String = _SafeStr_7351.getText();
         if(!isMandatoryFieldsFilled())
         {
            return;
         }
         _navigator.send(new _SafeCls_186(_loc1_,_loc3_,_loc2_));
      }
      
      private function onEndButtonClick(param1:_SafeCls_5966) : void
      {
         _navigator.send(new _SafeCls_1139(_navigator.data.roomEventData.adId));
         close();
      }
      
      private function onCancelButtonClick(param1:_SafeCls_5966) : void
      {
         close();
      }
      
      private function onUnfocus(param1:_SafeCls_5966) : void
      {
         if(_navigator.data.roomEventData != null)
         {
            save();
         }
      }
      
      private function onRoomAdError(param1:_SafeCls_480) : void
      {
         this.clearErrors();
         var _loc2_:_SafeCls_1341 = param1.getParser();
         var _loc3_:int = _loc2_.errorCode;
         if(_loc3_ == 0)
         {
            _SafeStr_7146.displayError(_navigator.getText("roomad.error.0.description"));
            _SafeStr_7146.setText(_loc2_.filteredText);
         }
         else if(_loc3_ == 1)
         {
            _SafeStr_7351.displayError(_navigator.getText("roomad.error.0.description"));
            _SafeStr_7351.setText(_loc2_.filteredText);
         }
      }
      
      private function isMandatoryFieldsFilled() : Boolean
      {
         this.clearErrors();
         if(!_SafeStr_7146.checkMandatory(_navigator.getText("navigator.eventsettings.nameerr")))
         {
            return false;
         }
         return true;
      }
      
      private function clearErrors() : void
      {
         _SafeStr_7146.clearErrors();
         _SafeStr_7351.clearErrors();
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_navigator.getXmlWindow("iro_event_settings"));
         addMouseClickListener(_window.findChildByTag("close"),onClose);
         _SafeStr_7146 = new TextFieldManager(_navigator,getInput("event_name"),25);
         _SafeStr_7351 = new TextFieldManager(_navigator,getInput("event_desc"),100);
         _SafeStr_7146.input.addEventListener("WE_UNFOCUSED",onUnfocus);
         _SafeStr_7351.input.addEventListener("WE_UNFOCUSED",onUnfocus);
         _navigator.communication.addHabboConnectionMessageEvent(new _SafeCls_480(onRoomAdError));
         _window.center();
      }
      
      private function addMouseClickListener(param1:_SafeCls_5959, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function find(param1:String) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_ == null)
         {
            throw new Error("Window element with name: " + param1 + " cannot be found!");
         }
         return _loc2_;
      }
      
      private function prepareEventTypes() : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc1_:String = null;
         var _loc3_:Array = [];
         _loc2_ = 1;
         while(_loc2_ < 100)
         {
            _loc4_ = "roomevent_type_" + _loc2_;
            _loc1_ = _navigator.getText(_loc4_);
            if(_loc1_ == null || _loc1_ == _loc4_)
            {
               break;
            }
            _loc3_.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_186 = "_-E2r"
 * @identifier _SafeCls_480 = "_-62c"
 * @identifier _SafeCls_1139 = "_-uk"
 * @identifier _SafeCls_1341 = "_-V1V"
 * @identifier _SafeCls_2000 = "_-oj"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafePkg_481 = "_-e1l"
 * @identifier _SafePkg_1342 = "_-jH"
 * @identifier _SafeStr_7146 = "_-11C"
 * @identifier _SafeStr_7351 = "_-H2D"
 */
