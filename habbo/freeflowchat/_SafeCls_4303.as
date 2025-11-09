package com.sulake.habbo.freeflowchat
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.habbo.freeflowchat.style._SafeCls_6135;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   
   public interface _SafeCls_4303 extends IUnknown
   {
      
      function get displayObject() : DisplayObject;
      
      function get chatStyleLibrary() : _SafeCls_6135;
      
      function get isDisabledInPreferences() : Boolean;
      
      function set isDisabledInPreferences(param1:Boolean) : void;
      
      function get preferedChatStyle() : int;
      
      function set preferedChatStyle(param1:int) : void;
      
      function createPreviewBitmap(param1:String, param2:int) : BitmapData;
      
      function clear() : void;
      
      function toggleVisibility() : void;
      
      function set visible(param1:Boolean) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4303 = "_-K2G"
 * @identifier _SafeCls_6135 = "_-RO"
 */
