package com.sulake.habbo.moderation
{
   import _SafePkg_1374._SafeCls_2046;
   import _SafePkg_329._SafeCls_328;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   
   public class SendMsgsCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static const TOPIC_ID_NOT_SELECTED:int = -999;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_7119:int;
      
      private var _targetUserName:String;
      
      private var _SafeStr_8855:_SafeCls_2046;
      
      private var _frame:_SafeCls_6138;
      
      private var _msgSelect:_SafeCls_6144;
      
      private var _SafeStr_7191:ITextFieldWindow;
      
      private var _disposed:Boolean;
      
      private var _placeHolderMessage:Boolean = true;
      
      public function SendMsgsCtrl(param1:ModerationManager, param2:int, param3:String, param4:_SafeCls_2046)
      {
         super();
         _main = param1;
         _SafeStr_7119 = param2;
         _targetUserName = param3;
         _SafeStr_8855 = param4;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_6138(_main.getXmlWindow("send_msgs"));
         _frame.caption = "Msg To: " + _targetUserName;
         _frame.findChildByName("send_message_but").procedure = onSendMessageButton;
         _SafeStr_7191 = ITextFieldWindow(_frame.findChildByName("message_input"));
         _SafeStr_7191.procedure = onInputClick;
         _msgSelect = _SafeCls_6144(_frame.findChildByName("msgTemplatesSelect"));
         prepareMessageSelection(_msgSelect);
         _msgSelect.procedure = onSelectTemplate;
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _frame.visible = true;
      }
      
      public function getType() : int
      {
         return 2;
      }
      
      public function getId() : String
      {
         return _targetUserName;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _frame;
      }
      
      private function prepareMessageSelection(param1:_SafeCls_6144) : void
      {
         _SafeCls_48.log("MSG TEMPLATES: " + _main.initMsg.messageTemplates.length);
         param1.populate(_main.initMsg.messageTemplates);
      }
      
      private function onSelectTemplate(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         var _loc3_:String = _main.initMsg.messageTemplates[_msgSelect.selection];
         if(_loc3_ != null)
         {
            _placeHolderMessage = false;
            _SafeStr_7191.text = _loc3_;
         }
      }
      
      private function onSendMessageButton(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_placeHolderMessage || _SafeStr_7191.text == "")
         {
            _main.windowManager.alert("Alert","You must input a message to the user",0,onAlertClose);
            return;
         }
         _SafeCls_48.log("Sending message...");
         _main.connection.send(new _SafeCls_328(_SafeStr_7119,_SafeStr_7191.text,-999,_SafeStr_8855 != null ? _SafeStr_8855.issueId : -1));
         this.dispose();
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onInputClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_FOCUSED")
         {
            return;
         }
         if(_placeHolderMessage)
         {
            _SafeStr_7191.text = "";
            _placeHolderMessage = false;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _msgSelect = null;
         _SafeStr_7191 = null;
         _main = null;
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_328 = "_-r1u"
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_7119 = "_-l1x"
 * @identifier _SafeStr_7191 = "_-J16"
 * @identifier _SafeStr_8855 = "_-jZ"
 */
