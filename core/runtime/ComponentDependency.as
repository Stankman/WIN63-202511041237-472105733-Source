package com.sulake.core.runtime
{
   public class ComponentDependency
   {
      
      private var _SafeStr_2529:IID;
      
      private var _SafeStr_3188:Function;
      
      private var _SafeStr_3123:Boolean;
      
      private var _eventListeners:Array;
      
      public function ComponentDependency(param1:IID, param2:Function, param3:Boolean = true, param4:Array = null)
      {
         super();
         _SafeStr_2529 = param1;
         _SafeStr_3188 = param2;
         _SafeStr_3123 = param3;
         _eventListeners = param4;
      }
      
      internal function get identifier() : IID
      {
         return _SafeStr_2529;
      }
      
      internal function get dependencySetter() : Function
      {
         return _SafeStr_3188;
      }
      
      internal function get isRequired() : Boolean
      {
         return _SafeStr_3123;
      }
      
      internal function get eventListeners() : Array
      {
         return _eventListeners;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2529 = "_-Db"
 * @identifier _SafeStr_3123 = "_-j12"
 * @identifier _SafeStr_3188 = "_-51r"
 */
