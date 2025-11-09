package com.sulake.habbo.friendlist
{
   import com.sulake.core.window._SafeCls_5986;
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class OpenedToWebPopup
   {
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_7078:_SafeCls_5986;
      
      private var _SafeStr_6799:Timer;
      
      public function OpenedToWebPopup(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
      }
      
      public function show(param1:int, param2:int) : void
      {
         if(_SafeStr_7078 != null)
         {
            close(null);
         }
         _SafeStr_7078 = getOpenedToWebAlert();
         if(_SafeStr_6799 != null)
         {
            _SafeStr_6799.stop();
         }
         _SafeStr_6799 = new Timer(2000,1);
         _SafeStr_6799.addEventListener("timer",close);
         _SafeStr_6799.start();
         _SafeStr_7078.x = param1;
         _SafeStr_7078.y = param2;
      }
      
      private function close(param1:Event) : void
      {
         _SafeStr_7078.destroy();
         _SafeStr_7078 = null;
      }
      
      private function getOpenedToWebAlert() : _SafeCls_5986
      {
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_friendList.getXmlWindow("opened_to_web_popup"));
         _friendList.refreshButton(_loc1_,"opened_to_web",true,null,0);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6799 = "_-J2T"
 * @identifier _SafeStr_7078 = "_-11g"
 */
