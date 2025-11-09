package com.sulake.habbo.friendbar.onBoardingHc
{
   import com.sulake.habbo.communication._SafeCls_59;
   import onBoardingHcUi.IUIContext;
   
   public interface _SafeCls_6261 extends IUIContext
   {
      
      function getLocalization(param1:String, param2:String = null) : String;
      
      function getProperty(param1:String, param2:String = null) : String;
      
      function nameChangeCompleted(param1:Boolean = true) : void;
      
      function showHideButtons(param1:Boolean) : void;
      
      function setNameGender(param1:String, param2:Boolean) : void;
      
      function editorFinished() : void;
      
      function get communicationManager() : _SafeCls_59;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_6261 = "_-za"
 */
