package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.wiredcontext.WiredContext;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1978
   {
      
      private var _SafeStr_3121:int;
      
      private var _SafeStr_2409:Array = [];
      
      private var _stuffIds2:Array = [];
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2373:String;
      
      private var _intParams:Array = [];
      
      private var _SafeStr_2421:Array = [];
      
      private var _SafeStr_3662:int;
      
      private var _SafeStr_3163:int;
      
      private var _SafeStr_2483:Array = [];
      
      private var _SafeStr_2428:Array = [];
      
      private var _SafeStr_3591:Boolean;
      
      private var _SafeStr_2874:InputSourcesConf;
      
      private var _SafeStr_3174:Boolean;
      
      private var _SafeStr_3038:WiredContext;
      
      private var _SafeStr_2816:Array = [];
      
      public function _SafeCls_1978(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_3121 = param1.readInteger();
         var _loc9_:int = param1.readInteger();
         var _loc7_:int = 0;
         while(0 < _loc9_)
         {
            var _loc2_:int = param1.readInteger();
            _SafeStr_2409.push(0);
            _loc7_++;
         }
         var _loc3_:int = param1.readInteger();
         _loc7_ = 0;
         while(0 < _loc3_)
         {
            var _loc10_:int = param1.readInteger();
            _stuffIds2.push(0);
            _loc7_++;
         }
         _SafeStr_3662 = param1.readInteger();
         _SafeStr_2485 = param1.readInteger();
         _SafeStr_2373 = param1.readString();
         var _loc4_:int = param1.readInteger();
         _loc7_ = 0;
         while(0 < _loc4_)
         {
            _intParams.push(param1.readInteger());
            _loc7_++;
         }
         var _loc6_:int = param1.readInteger();
         _loc7_ = 0;
         while(0 < _loc6_)
         {
            _SafeStr_2421.push(param1.readString());
            _loc7_++;
         }
         var _loc5_:int = param1.readInteger();
         _loc7_ = 0;
         while(0 < _loc5_)
         {
            _SafeStr_2483.push(param1.readInteger());
            _loc7_++;
         }
         var _loc11_:int = param1.readInteger();
         _loc7_ = 0;
         while(0 < _loc11_)
         {
            _SafeStr_2428.push(param1.readInteger());
            _loc7_++;
         }
         _SafeStr_3163 = param1.readInteger();
         readDefinitionSpecifics(param1);
         _SafeStr_3591 = param1.readBoolean();
         _SafeStr_2874 = new InputSourcesConf(param1);
         _SafeStr_3174 = param1.readBoolean();
         readTypeSpecifics(param1);
         _SafeStr_3038 = new WiredContext(param1);
         var _loc8_:int = param1.readInteger();
         _loc7_ = 0;
         while(0 < _loc8_)
         {
            _SafeStr_2816.push(param1.readInteger());
            _loc7_++;
         }
      }
      
      public function get furniLimit() : int
      {
         return _SafeStr_3121;
      }
      
      public function get stuffIds() : Array
      {
         return _SafeStr_2409;
      }
      
      public function set stuffIds(param1:Array) : void
      {
         _SafeStr_2409 = param1;
      }
      
      public function get stuffIds2() : Array
      {
         return _stuffIds2;
      }
      
      public function set stuffIds2(param1:Array) : void
      {
         _stuffIds2 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get stringParam() : String
      {
         return _SafeStr_2373;
      }
      
      public function set stringParam(param1:String) : void
      {
         _SafeStr_2373 = param1;
      }
      
      public function get intParams() : Array
      {
         return _intParams;
      }
      
      public function set intParams(param1:Array) : void
      {
         _intParams = param1;
      }
      
      public function get variableIds() : Array
      {
         return _SafeStr_2421;
      }
      
      public function set variableIds(param1:Array) : void
      {
         _SafeStr_2421 = param1;
      }
      
      public function get furniSourceTypes() : Array
      {
         return _SafeStr_2483;
      }
      
      public function set furniSourceTypes(param1:Array) : void
      {
         _SafeStr_2483 = param1;
      }
      
      public function get userSourceTypes() : Array
      {
         return _SafeStr_2428;
      }
      
      public function set userSourceTypes(param1:Array) : void
      {
         _SafeStr_2428 = param1;
      }
      
      public function get advancedMode() : Boolean
      {
         return _SafeStr_3591;
      }
      
      public function get inputSourcesConf() : InputSourcesConf
      {
         return _SafeStr_2874;
      }
      
      public function get code() : int
      {
         return _SafeStr_3163;
      }
      
      public function get stuffTypeId() : int
      {
         return _SafeStr_3662;
      }
      
      public function getBoolean(param1:int) : Boolean
      {
         return _intParams[param1] == 1;
      }
      
      public function getString(param1:int = -1, param2:String = "\t") : String
      {
         if(param1 == -1)
         {
            return _SafeStr_2373;
         }
         var _loc3_:Array = _SafeStr_2373.split(param2);
         return _loc3_.length > param1 ? _loc3_[param1] : "";
      }
      
      public function getInt(param1:int) : int
      {
         return _intParams[param1];
      }
      
      public function get allowWallFurni() : Boolean
      {
         return _SafeStr_3174;
      }
      
      public function get wiredContext() : WiredContext
      {
         return _SafeStr_3038;
      }
      
      public function get defaultIntParams() : Array
      {
         return _SafeStr_2816;
      }
      
      protected function readDefinitionSpecifics(param1:IMessageDataWrapper) : void
      {
      }
      
      protected function readTypeSpecifics(param1:IMessageDataWrapper) : void
      {
      }
      
      public function get usingCustomInputSources() : Boolean
      {
         return _SafeStr_2874.isUsingAdvancedSettings(furniSourceTypes,userSourceTypes);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeStr_2373 = "_-22Q"
 * @identifier _SafeStr_2409 = "_-gj"
 * @identifier _SafeStr_2421 = "_-e9"
 * @identifier _SafeStr_2428 = "_-r1R"
 * @identifier _SafeStr_2483 = "_-Qh"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_2816 = "_-I1S"
 * @identifier _SafeStr_2874 = "_-Ik"
 * @identifier _SafeStr_3038 = "_-32M"
 * @identifier _SafeStr_3121 = "_-Rs"
 * @identifier _SafeStr_3163 = "_-qn"
 * @identifier _SafeStr_3174 = "_-x1O"
 * @identifier _SafeStr_3591 = "_-ns"
 * @identifier _SafeStr_3662 = "_-D2h"
 */
