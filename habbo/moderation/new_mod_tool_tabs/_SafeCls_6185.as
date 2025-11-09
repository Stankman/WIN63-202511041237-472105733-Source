package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.moderation._SafeCls_6003;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_6185 implements _SafeCls_47
   {
      
      private var _SafeStr_8739:_SafeCls_6003;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_3008:Boolean = false;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function _SafeCls_6185(param1:_SafeCls_6003, param2:_SafeCls_5986)
      {
         super();
         _SafeStr_8739 = param1;
         _window = param2;
         param2.visible = false;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_3008 != param1)
         {
            _SafeStr_3008 = param1;
            _window.visible = param1;
         }
      }
      
      public function get tool() : _SafeCls_6003
      {
         return _SafeStr_8739;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_3008;
      }
      
      public function onOpen() : void
      {
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         _window = null;
         _SafeStr_8739 = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6003 = "_-2m"
 * @identifier _SafeCls_6185 = "_-d3"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_3008 = "_-Te"
 * @identifier _SafeStr_8739 = "_-U1p"
 */
