package com.sulake.habbo.navigator.context
{
   import _SafePkg_205._SafeCls_2030;
   import _SafePkg_205._SafeCls_2092;
   import _SafePkg_1386._SafeCls_1385;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class ContextContainer
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_8194:_SafeCls_58;
      
      private var _SafeStr_2822:Vector.<_SafeCls_2030> = new Vector.<_SafeCls_2030>();
      
      public function ContextContainer(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function hasContextFor(param1:String) : Boolean
      {
         if(!_SafeStr_8194)
         {
            return false;
         }
         return _SafeStr_8194.hasKey(param1);
      }
      
      public function initialize(param1:_SafeCls_1385) : void
      {
         _SafeStr_8194 = new _SafeCls_58();
         for each(var _loc2_ in param1.topLevelContexts)
         {
            _SafeStr_8194.add(_loc2_.searchCode,_loc2_.quickLinks);
         }
      }
      
      public function getTopLevelSearches() : Array
      {
         return _SafeStr_8194.getKeys();
      }
      
      public function get savedSearches() : Vector.<_SafeCls_2030>
      {
         return _SafeStr_2822;
      }
      
      public function set savedSearches(param1:Vector.<_SafeCls_2030>) : void
      {
         _SafeStr_2822 = param1;
      }
      
      public function isReady() : Boolean
      {
         return _SafeStr_8194 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1385 = "_-sT"
 * @identifier _SafeCls_2030 = "_-02L"
 * @identifier _SafeCls_2092 = "_-31v"
 * @identifier _SafePkg_205 = "_-Rx"
 * @identifier _SafePkg_1386 = "_-cu"
 * @identifier _SafeStr_2822 = "_-Lo"
 * @identifier _SafeStr_8194 = "_-P1B"
 */
