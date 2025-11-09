package com.sulake.habbo.communication.login
{
   import com.sulake.habbo.communication._SafeCls_59;
   import flash.events.IEventDispatcher;
   
   public interface ILoginProvider extends IEventDispatcher
   {
      
      function closeCaptcha() : void;
      
      function init(param1:_SafeCls_59) : void;
      
      function loginWithCredentials(param1:String, param2:String, param3:int = 0) : void;
      
      function loginWithCredentialsWeb(param1:String) : void;
      
      function selectAvatar(param1:int) : void;
      
      function selectAvatarUniqueid(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_59 = "_-B23"
 */
