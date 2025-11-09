package com.sulake.habbo.ui.widget.avatarinfo.botskills
{
   import _SafePkg_564._SafeCls_1103;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.avatarinfo.AvatarInfoWidget;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.geom.Point;
   
   public class BotChatterMarkovConfiguration extends BotSkillConfigurationViewBase
   {
      
      public function BotChatterMarkovConfiguration(param1:AvatarInfoWidget)
      {
         super(param1);
      }
      
      private static function sanitizeBotChatString(param1:String) : String
      {
         var _loc2_:* = param1;
         return _loc2_.replace(/;#;/g," ");
      }
      
      override protected function get windowAssetName() : String
      {
         return "chatter_configuration_xml";
      }
      
      override protected function get skillType() : int
      {
         return 2;
      }
      
      override public function dispose() : void
      {
         close();
         super.dispose();
      }
      
      override public function open(param1:int, param2:Point = null) : void
      {
         super.open(param1,param2);
         _window.procedure = procedure;
      }
      
      override public function parseConfiguration(param1:String) : void
      {
         var _loc2_:Array = null;
         if(param1.indexOf(";#;") == -1)
         {
            _loc2_ = param1.split(";");
         }
         else
         {
            _loc2_ = param1.split(";#;");
         }
         if(_loc2_.length == 3 && _window)
         {
            text = _loc2_[0];
            autoChat = String(_loc2_[1]).toLowerCase() == "true" || _loc2_[1] == "1";
            chatDelay = int(_loc2_[2]);
            markovEnabled = false;
         }
         else if(_loc2_.length == 4 && _window)
         {
            text = _loc2_[0];
            autoChat = String(_loc2_[1]).toLowerCase() == "true" || _loc2_[1] == "1";
            chatDelay = int(_loc2_[2]);
            markovEnabled = String(_loc2_[3]).toLowerCase() == "true" || _loc2_[3] == "1";
         }
      }
      
      override protected function deactivateInputs() : void
      {
         _window.findChildByName("chat_text").deactivate();
         _window.findChildByName("auto_chat_checkbox").deactivate();
         _window.findChildByName("markov_checkbox").deactivate();
         _window.findChildByName("chat_delay_text").deactivate();
      }
      
      private function set text(param1:String) : void
      {
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("chat_text"));
         _loc2_.text = param1;
         _loc2_.activate();
      }
      
      private function get text() : String
      {
         return ITextWindow(_window.findChildByName("chat_text")).text;
      }
      
      private function set autoChat(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_6016 = _SafeCls_6016(_window.findChildByName("auto_chat_checkbox"));
         _loc2_.isSelected = param1;
         _loc2_.activate();
      }
      
      private function get autoChat() : Boolean
      {
         return _SafeCls_6016(_window.findChildByName("auto_chat_checkbox")).isSelected;
      }
      
      private function set markovEnabled(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_6016 = _SafeCls_6016(_window.findChildByName("markov_checkbox"));
         _loc2_.isSelected = param1;
         _loc2_.activate();
      }
      
      private function get markovEnabled() : Boolean
      {
         return _SafeCls_6016(_window.findChildByName("markov_checkbox")).isSelected;
      }
      
      private function set chatDelay(param1:int) : void
      {
         var _loc2_:ITextWindow = ITextWindow(_window.findChildByName("chat_delay_text"));
         _loc2_.text = param1.toString();
         _loc2_.activate();
      }
      
      private function get chatDelay() : int
      {
         return int(ITextWindow(_window.findChildByName("chat_delay_text")).text);
      }
      
      private function get botCommandString() : String
      {
         return sanitizeBotChatString(text) + ";#;" + autoChat + ";#;" + chatDelay + ";#;" + markovEnabled;
      }
      
      private function procedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "save_button":
                  _SafeStr_6541.handler.container.connection.send(new _SafeCls_1103(_SafeStr_2526,2,botCommandString));
                  close();
                  break;
               case "cancel_button":
                  close();
                  break;
               case "help_link":
                  HabboWebTools.navigateToURL(_SafeStr_6541.configuration.getProperty("link.format.bots.help"),"habboMain");
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1103 = "_-d12"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafePkg_564 = "_-Jc"
 * @identifier _SafeStr_2526 = "_-gz"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
