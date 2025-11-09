package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   
   public class _SafeCls_6409 extends _SafeCls_6296
   {
      
      private static const STRING_PARAM_DELIMITER:String = "\t";
      
      private var _SafeStr_6578:HabboUserDefinedRoomEvents;
      
      private var _figureString:String;
      
      private var _botName:String;
      
      private var _window:_SafeCls_5986;
      
      public function _SafeCls_6409()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6467.BOT_CHANGE_FIGURE;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _SafeStr_6578 = param3;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:String = getInput(cont,"bot_name").text;
         return _loc1_ + "\t" + _figureString;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         var _loc2_:Array = param1.stringParam.split("\t");
         if(_loc2_.length > 0)
         {
            _botName = _loc2_[0];
         }
         if(_loc2_.length > 1)
         {
            _figureString = _loc2_[1];
         }
         getInput(cont,"bot_name").text = _botName;
         _SafeCls_6167(_SafeCls_6062(cont.findChildByName("avatar_image")).widget).figure = _figureString;
         cont.findChildByName("capture_figure").procedure = captureFigureButtonProcedure;
         _window = cont;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function getInput(param1:_SafeCls_5986, param2:String) : ITextFieldWindow
      {
         return ITextFieldWindow(param1.findChildByName(param2));
      }
      
      private function captureFigureButtonProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _figureString = _SafeStr_6578.sessionDataManager.figure;
            _SafeCls_6167(_SafeCls_6062(_window.findChildByName("avatar_image")).widget).figure = _figureString;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6296 = "_-R1z"
 * @identifier _SafeCls_6409 = "_-Aa"
 * @identifier _SafeCls_6467 = "_-GY"
 * @identifier _SafeStr_6578 = "_-w1v"
 */
