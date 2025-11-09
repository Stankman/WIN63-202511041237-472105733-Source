package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import flash.utils.Dictionary;
   
   public class _SafeCls_1570 implements IMessageParser
   {
      
      private var _allVariablesHash:int;
      
      private var _SafeStr_2722:Boolean;
      
      private var _SafeStr_2491:Vector.<String>;
      
      private var _SafeStr_2375:Dictionary;
      
      public function _SafeCls_1570()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _allVariablesHash = 0;
         _SafeStr_2722 = false;
         _SafeStr_2491 = null;
         _SafeStr_2375 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _allVariablesHash = param1.readInteger();
         _SafeStr_2722 = param1.readBoolean();
         var _loc2_:int = param1.readInteger();
         _SafeStr_2491 = new Vector.<String>();
         var _loc5_:int = 0;
         while(0 < _loc2_)
         {
            _SafeStr_2491.push(param1.readString());
            _loc5_++;
         }
         var _loc3_:int = param1.readInteger();
         _SafeStr_2375 = new Dictionary();
         _loc5_ = 0;
         while(0 < _loc3_)
         {
            var _loc6_:int = param1.readInteger();
            var _loc4_:WiredVariable = new WiredVariable(param1);
            _SafeStr_2375[null] = 0;
            _loc5_++;
         }
         return true;
      }
      
      public function get isLastChunk() : Boolean
      {
         return _SafeStr_2722;
      }
      
      public function get removedVariables() : Vector.<String>
      {
         return _SafeStr_2491;
      }
      
      public function get addedOrUpdated() : Dictionary
      {
         return _SafeStr_2375;
      }
      
      public function get allVariablesHash() : int
      {
         return _allVariablesHash;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1570 = "_-Fx"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2375 = "_-m1m"
 * @identifier _SafeStr_2491 = "_-G1z"
 * @identifier _SafeStr_2722 = "_-Lf"
 */
