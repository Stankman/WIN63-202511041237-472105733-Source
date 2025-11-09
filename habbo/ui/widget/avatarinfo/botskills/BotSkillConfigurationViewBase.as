package com.sulake.habbo.ui.widget.avatarinfo.botskills
{
   import _SafePkg_564._SafeCls_563;
   import _SafePkg_259._SafeCls_1304;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.ui.widget.avatarinfo.AvatarInfoWidget;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BotSkillConfigurationViewBase implements _SafeCls_6178
   {
      
      private var _SafeStr_7799:IMessageEvent;
      
      protected var _SafeStr_6541:AvatarInfoWidget;
      
      protected var _window:_SafeCls_5986;
      
      protected var _SafeStr_2526:int;
      
      public function BotSkillConfigurationViewBase(param1:AvatarInfoWidget)
      {
         super();
         _SafeStr_6541 = param1;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6541)
         {
            if(_SafeStr_6541.handler.container.connection && _SafeStr_7799)
            {
               _SafeStr_6541.handler.container.connection.removeMessageEvent(_SafeStr_7799);
               _SafeStr_7799 = null;
            }
            _SafeStr_6541 = null;
         }
         _SafeStr_2526 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6541 == null;
      }
      
      public function open(param1:int, param2:Point = null) : void
      {
         _SafeStr_2526 = param1;
         if(!_SafeStr_7799)
         {
            _SafeStr_7799 = new _SafeCls_1304(onBotCommandConfigurationEvent);
            _SafeStr_6541.handler.container.connection.addMessageEvent(_SafeStr_7799);
         }
         _SafeStr_6541.handler.container.connection.send(new _SafeCls_563(_SafeStr_2526,skillType));
         if(!_window)
         {
            var _loc3_:XML = _SafeStr_6541.assets.getAssetByName(windowAssetName).content as XML;
            _window = _SafeStr_6541.windowManager.buildFromXML(null,1) as _SafeCls_5986;
         }
         if(param2)
         {
            var _loc4_:Rectangle = _window.rectangle;
            _window.x = param2.x - null.width / 2;
            _window.y = param2.y - null.height;
         }
         fitToScreen();
         _window.visible = true;
         deactivateInputs();
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function parseConfiguration(param1:String) : void
      {
      }
      
      protected function deactivateInputs() : void
      {
      }
      
      protected function get windowAssetName() : String
      {
         return "";
      }
      
      protected function get skillType() : int
      {
         return -1;
      }
      
      private function onBotCommandConfigurationEvent(param1:_SafeCls_1304) : void
      {
         if(param1.getParser().botId == _SafeStr_2526 && param1.getParser().commandId == skillType)
         {
            parseConfiguration(param1.getParser().data);
         }
      }
      
      private function fitToScreen() : void
      {
         var _loc1_:Rectangle = new Rectangle();
         _window.getGlobalRectangle(_loc1_);
         if(_loc1_.top < 0)
         {
            _window.y += -_loc1_.top;
         }
         if(_loc1_.left < 0)
         {
            _window.x += -_loc1_.left;
         }
         if(_loc1_.right > _window.desktop.width)
         {
            _window.x -= _loc1_.right - _window.desktop.width;
         }
         if(_loc1_.bottom > _window.desktop.height)
         {
            _window.y -= _loc1_.bottom - _window.desktop.height;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_563 = "_-n1h"
 * @identifier _SafeCls_1304 = "_-J1o"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6178 = "_-711"
 * @identifier _SafePkg_259 = "_-Yt"
 * @identifier _SafePkg_564 = "_-Jc"
 * @identifier _SafeStr_2526 = "_-gz"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7799 = "_-hl"
 */
