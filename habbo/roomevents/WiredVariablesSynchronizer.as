package com.sulake.habbo.roomevents
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_218._SafeCls_833;
   import _SafePkg_218._SafeCls_488;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_1118;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_641;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_1570;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class WiredVariablesSynchronizer implements _SafeCls_47
   {
      
      private static var STATUS_IDLE:int = 0;
      
      private static var STATUS_AWAIT_HASH:int = 1;
      
      private static var STATUS_AWAIT_DIFFS:int = 2;
      
      private static var REQUEST_OFFSET:int = 800;
      
      private static var INVALIDATE_REQUEST_OFFSET:int = 4000;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7183:Number = -1;
      
      private var _status:int = STATUS_IDLE;
      
      private var _allVariablesHash:int;
      
      private var _SafeStr_6999:Dictionary = null;
      
      private var _variableIdToHash:Dictionary = null;
      
      private var _listeners:Vector.<Function> = new Vector.<Function>();
      
      private var _SafeStr_2128:HabboUserDefinedRoomEvents;
      
      private var _messageEvents:Array;
      
      public function WiredVariablesSynchronizer(param1:HabboUserDefinedRoomEvents)
      {
         super();
         this._SafeStr_2128 = param1;
         _messageEvents = [];
         _messageEvents.push(new _SafeCls_488(onAllVariablesHashEvent));
         _messageEvents.push(new _SafeCls_833(onAllVariablesDiffEvent));
         for each(var _loc2_ in _messageEvents)
         {
            _SafeStr_2128.communication.addHabboConnectionMessageEvent(_loc2_);
         }
      }
      
      public function getAllVariables(param1:Function, param2:Boolean = true, param3:int = 0) : Boolean
      {
         if(_status != STATUS_IDLE && _SafeStr_7183 < getTimer() - INVALIDATE_REQUEST_OFFSET)
         {
            _status = STATUS_IDLE;
         }
         if(_status != STATUS_IDLE)
         {
            addListener(param1);
            return false;
         }
         if(_SafeStr_7183 > getTimer() - REQUEST_OFFSET)
         {
            param1(sortedCachedVariables);
            return true;
         }
         if(!param2 && _SafeStr_6999 != null)
         {
            param1(sortedCachedVariables);
            return true;
         }
         _SafeStr_7183 = getTimer();
         _status = STATUS_AWAIT_HASH;
         addListener(param1);
         if(param3 != 0)
         {
            onAllVariablesHash(param3);
         }
         else
         {
            _SafeStr_2128.send(new _SafeCls_641());
         }
         return false;
      }
      
      public function getCachedVariableById(param1:String) : WiredVariable
      {
         return _SafeStr_6999[param1];
      }
      
      private function onAllVariablesHashEvent(param1:_SafeCls_488) : void
      {
         onAllVariablesHash(param1.getParser().allVariablesHash);
      }
      
      private function onAllVariablesHash(param1:int) : void
      {
         if(_status != STATUS_AWAIT_HASH)
         {
            return;
         }
         _SafeStr_7183 = getTimer();
         if(param1 == _allVariablesHash)
         {
            updateListeners();
            _status = STATUS_IDLE;
         }
         else
         {
            _allVariablesHash = param1;
            _status = STATUS_AWAIT_DIFFS;
            _SafeStr_2128.send(new _SafeCls_1118(_variableIdToHash));
         }
      }
      
      private function onAllVariablesDiffEvent(param1:_SafeCls_833) : void
      {
         if(_status != STATUS_AWAIT_DIFFS)
         {
            return;
         }
         _SafeStr_7183 = getTimer();
         var _loc2_:_SafeCls_1570 = param1.getParser();
         _allVariablesHash = _loc2_.allVariablesHash;
         if(_SafeStr_6999 == null)
         {
            _SafeStr_6999 = new Dictionary();
            _variableIdToHash = new Dictionary();
         }
         deleteVariablesInCache(_loc2_.removedVariables);
         updateVariablesInCache(_loc2_.addedOrUpdated);
         if(_loc2_.isLastChunk)
         {
            updateListeners();
            _status = STATUS_IDLE;
         }
      }
      
      private function deleteVariablesInCache(param1:Vector.<String>) : void
      {
         for each(var _loc2_ in param1)
         {
            if(_loc2_ in _SafeStr_6999)
            {
               delete _SafeStr_6999[_loc2_];
               delete _variableIdToHash[_loc2_];
            }
         }
      }
      
      private function updateVariablesInCache(param1:Dictionary) : void
      {
         var _loc3_:int = 0;
         for(var _loc2_ in param1)
         {
            _loc3_ = int(param1[_loc2_]);
            _SafeStr_6999[_loc2_.variableId] = _loc2_;
            _variableIdToHash[_loc2_.variableId] = _loc3_;
         }
      }
      
      private function get sortedCachedVariables() : Vector.<WiredVariable>
      {
         if(_SafeStr_6999 == null)
         {
            return new Vector.<WiredVariable>();
         }
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_6999)
         {
            _loc1_.push(_loc2_);
         }
         Util.sortVariables(_loc1_);
         return _loc1_;
      }
      
      private function addListener(param1:Function) : void
      {
         if(_listeners.indexOf(param1) == -1)
         {
            _listeners.push(param1);
         }
      }
      
      public function removeListener(param1:Function) : void
      {
         var _loc2_:int = int(_listeners.indexOf(param1));
         if(_loc2_ != -1)
         {
            _listeners.removeAt(_loc2_);
         }
      }
      
      private function updateListeners() : void
      {
         var _loc1_:Vector.<WiredVariable> = sortedCachedVariables;
         for each(var _loc2_ in _listeners)
         {
            _loc2_(_loc1_);
         }
         _listeners.splice(0,_listeners.length);
      }
      
      public function clear() : void
      {
         _listeners = new Vector.<Function>();
         _SafeStr_6999 = null;
         _variableIdToHash = null;
         _allVariablesHash = 0;
         _SafeStr_7183 = -1;
         _status = STATUS_IDLE;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _listeners = null;
         _SafeStr_7183 = -1;
         _status = STATUS_IDLE;
         _allVariablesHash = 0;
         _SafeStr_6999 = null;
         _variableIdToHash = null;
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_2128.communication.removeHabboConnectionMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_2128 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_488 = "_-ht"
 * @identifier _SafeCls_641 = "_-j1k"
 * @identifier _SafeCls_833 = "_-ce"
 * @identifier _SafeCls_1118 = "_-dZ"
 * @identifier _SafeCls_1570 = "_-Fx"
 * @identifier _SafePkg_218 = "_-Yj"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_6999 = "_-61r"
 * @identifier _SafeStr_7183 = "_-w13"
 */
