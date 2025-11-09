package com.sulake.habbo.avatar
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6138;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_4384 extends IUnknown
   {
      
      function openEditor(param1:uint, param2:_SafeCls_6088, param3:Array = null, param4:Boolean = false, param5:String = null, param6:String = "generic") : _SafeCls_6138;
      
      function embedEditorToContext(param1:uint, param2:_SafeCls_5986, param3:_SafeCls_6088 = null, param4:Array = null, param5:Boolean = false, param6:Boolean = false) : Boolean;
      
      function loadAvatarInEditor(param1:uint, param2:String, param3:String, param4:int = 0) : void;
      
      function loadOwnAvatarInEditor(param1:uint) : void;
      
      function get events() : IEventDispatcher;
      
      function close(param1:uint) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4384 = "_-z1L"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6088 = "_-qx"
 * @identifier _SafeCls_6138 = "_-pT"
 */
