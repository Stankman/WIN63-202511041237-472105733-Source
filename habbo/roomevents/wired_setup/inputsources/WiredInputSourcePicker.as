package com.sulake.habbo.roomevents.wired_setup.inputsources
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.InputSourcesConf;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.*;
   import com.sulake.habbo.roomevents.wired_setup.common._SafeCls_6460;
   import flash.utils.Dictionary;
   
   public class WiredInputSourcePicker implements _SafeCls_6191, _SafeCls_47
   {
      
      public static var _SafeStr_6632:int = 0;
      
      public static var USER_SOURCE:int = 1;
      
      public static var MERGED_SOURCE:int = 2;
      
      public static var STUFF_PICKING_MODE_NONE:int = 0;
      
      public static var STUFF_PICKING_MODE_1:int = 1;
      
      public static var STUFF_PICKING_MODE_2:int = 2;
      
      private var _disposed:Boolean = false;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7221:int;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_6723:_SafeCls_1978;
      
      private var _SafeStr_6806:_SafeCls_6156;
      
      private var _selectionCache:Dictionary;
      
      private var _SafeStr_9530:String;
      
      private var _SafeStr_9092:int;
      
      private var _SafeStr_9944:Boolean;
      
      private var _SafeStr_8412:Boolean;
      
      public function WiredInputSourcePicker(param1:HabboUserDefinedRoomEvents, param2:int, param3:int)
      {
         super();
         this._roomEvents = param1;
         this._SafeStr_7221 = param2;
         this._SafeStr_2485 = param3;
         if(_SafeStr_7221 == MERGED_SOURCE)
         {
            _selectionCache = new Dictionary();
         }
      }
      
      public static function getTypeNameForSource(param1:int) : String
      {
         if(param1 == _SafeStr_6632)
         {
            return "furni";
         }
         if(param1 == USER_SOURCE)
         {
            return "users";
         }
         if(param1 == _SafeCls_6460.CONTEXT_SOURCE)
         {
            return "context";
         }
         if(param1 == _SafeCls_6460.GLOBAL_SOURCE)
         {
            return "global";
         }
         return "";
      }
      
      public function onChangeInputSource(param1:Boolean) : void
      {
         var _loc9_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:InputSourcesConf = _SafeStr_6723.inputSourcesConf;
         if(_SafeStr_7221 == _SafeStr_6632)
         {
            _loc9_ = _loc4_.getAllowedFurniSources(_SafeStr_2485);
            _loc2_ = int(_SafeStr_6723.furniSourceTypes[_SafeStr_2485]);
            _loc3_ = int(_loc9_.indexOf(_loc2_));
         }
         else if(_SafeStr_7221 == USER_SOURCE)
         {
            _loc9_ = _loc4_.getAllowedUserSources(_SafeStr_2485);
            _loc2_ = int(_SafeStr_6723.userSourceTypes[_SafeStr_2485]);
            _loc3_ = int(_loc9_.indexOf(_loc2_));
         }
         else
         {
            _loc7_ = _SafeStr_6806.mergedSelections()[_SafeStr_2485];
            _loc5_ = int(_loc7_[0]);
            _loc6_ = int(_loc7_[1]);
            _loc8_ = _SafeStr_6806.getMergedType(_SafeStr_2485);
            if(_loc8_ == _SafeStr_6632)
            {
               _loc9_ = _loc4_.getAllowedFurniSources(_loc5_);
               _loc2_ = int(_SafeStr_6723.furniSourceTypes[_loc5_]);
               _loc3_ = int(_loc9_.indexOf(_loc2_));
            }
            else
            {
               if(_loc8_ != USER_SOURCE)
               {
                  return;
               }
               _loc9_ = _loc4_.getAllowedUserSources(_loc6_);
               _loc2_ = int(_SafeStr_6723.userSourceTypes[_loc6_]);
               _loc3_ = int(_loc9_.indexOf(_loc2_));
            }
         }
         if(_loc3_ == -1)
         {
            _loc3_ = 0;
         }
         else if(param1)
         {
            _loc3_ = (_loc3_ + 1) % _loc9_.length;
         }
         else
         {
            _loc3_ = (_loc3_ - 1 + _loc9_.length) % _loc9_.length;
         }
         if(_SafeStr_7221 == _SafeStr_6632)
         {
            _SafeStr_6723.furniSourceTypes[_SafeStr_2485] = _loc9_[_loc3_];
         }
         else if(_SafeStr_7221 == USER_SOURCE)
         {
            _SafeStr_6723.userSourceTypes[_SafeStr_2485] = _loc9_[_loc3_];
         }
         else if(_loc8_ == _SafeStr_6632)
         {
            _SafeStr_6723.furniSourceTypes[_loc5_] = _loc9_[_loc3_];
         }
         else if(_loc8_ == USER_SOURCE)
         {
            _SafeStr_6723.userSourceTypes[_loc6_] = _loc9_[_loc3_];
         }
         refreshContainer(_SafeStr_6723,_SafeStr_6806);
      }
      
      public function set sourceType(param1:int) : void
      {
         var _loc4_:int = 0;
         if(_SafeStr_7221 != MERGED_SOURCE)
         {
            return;
         }
         var _loc2_:int = _SafeStr_6806.getMergedType(_SafeStr_2485);
         _SafeStr_6806.setMergedType(_SafeStr_2485,param1);
         if(_loc2_ == _SafeStr_6632)
         {
            _selectionCache[_loc2_] = _SafeStr_6723.furniSourceTypes[_SafeStr_2485];
         }
         else if(_loc2_ == USER_SOURCE)
         {
            _selectionCache[_loc2_] = _SafeStr_6723.userSourceTypes[_SafeStr_2485];
         }
         var _loc3_:InputSourcesConf = _SafeStr_6723.inputSourcesConf;
         if(param1 == _SafeStr_6632)
         {
            _loc4_ = int(param1 in _selectionCache ? _selectionCache[param1] : _loc3_.getAllowedFurniSources(_SafeStr_2485)[0]);
            _SafeStr_6723.furniSourceTypes[_SafeStr_2485] = _loc4_;
         }
         else if(param1 == USER_SOURCE)
         {
            _loc4_ = int(param1 in _selectionCache ? _selectionCache[param1] : _loc3_.getAllowedUserSources(_SafeStr_2485)[0]);
            _SafeStr_6723.userSourceTypes[_SafeStr_2485] = _loc4_;
         }
         refreshContainer(_SafeStr_6723,_SafeStr_6806);
      }
      
      public function refreshContainer(param1:_SafeCls_1978, param2:_SafeCls_6156) : void
      {
         var _loc14_:int = 0;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:String = null;
         if(_SafeStr_6723 != param1 || _SafeStr_6806 != param2)
         {
            _SafeStr_6723 = param1;
            _SafeStr_6806 = param2;
            if(_SafeStr_7221 == MERGED_SOURCE)
            {
               _selectionCache = new Dictionary();
            }
         }
         var _loc3_:Boolean = false;
         if(_SafeStr_7221 == _SafeStr_6632)
         {
            _loc9_ = "furni";
            _loc14_ = int(param1.furniSourceTypes[_SafeStr_2485]);
         }
         else if(_SafeStr_7221 == USER_SOURCE)
         {
            _loc9_ = "users";
            _loc14_ = int(param1.userSourceTypes[_SafeStr_2485]);
         }
         else
         {
            _loc10_ = param2.mergedSelections()[_SafeStr_2485];
            _loc7_ = int(_loc10_[0]);
            _loc8_ = int(_loc10_[1]);
            _loc11_ = param2.getMergedType(_SafeStr_2485);
            if(_loc11_ == _SafeStr_6632)
            {
               _loc9_ = "furni";
               _loc14_ = int(param1.furniSourceTypes[_loc7_]);
            }
            else if(_loc11_ == USER_SOURCE)
            {
               _loc9_ = "users";
               _loc14_ = int(param1.userSourceTypes[_loc8_]);
            }
            else
            {
               _loc3_ = true;
               _loc9_ = getTypeNameForSource(param2.getMergedType(_SafeStr_2485));
            }
         }
         if(_loc3_)
         {
            _loc4_ = "wiredfurni.params.sources." + _loc9_;
         }
         else
         {
            _loc4_ = "wiredfurni.params.sources." + _loc9_ + "." + _loc14_;
         }
         var _loc15_:String = _roomEvents.localization.getLocalization(_loc4_,_loc4_);
         _SafeStr_9092 = STUFF_PICKING_MODE_NONE;
         if(_loc9_ == "furni")
         {
            var _loc13_:Boolean = param1.inputSourcesConf.isDualFurniPickingMode();
            var _loc6_:Boolean = wiredCtrl.hidePickFurniInstructions;
            var _loc5_:int = STUFF_PICKING_MODE_NONE;
            if(_loc14_ == 100)
            {
               var _loc12_:Array = wiredCtrl.getStuffIds();
               _loc5_ = STUFF_PICKING_MODE_1;
            }
            else if(_loc14_ == 101)
            {
               _loc12_ = wiredCtrl.getStuffIds2();
               _loc5_ = STUFF_PICKING_MODE_2;
            }
         }
         _SafeStr_9944 = _loc3_;
         _SafeStr_9530 = _loc15_;
         _SafeStr_8412 = param2.isInputSourceDisabled(_SafeStr_2485,_SafeStr_7221);
      }
      
      public function get sourceType() : int
      {
         return _SafeStr_7221;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get selectedText() : String
      {
         return _SafeStr_9530;
      }
      
      public function get isButtonsDisabled() : Boolean
      {
         return _SafeStr_9944;
      }
      
      public function get stuffPickingSpecialMode() : int
      {
         return _SafeStr_9092;
      }
      
      private function get wiredCtrl() : _SafeCls_6035
      {
         return _roomEvents.wiredCtrl;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_8412;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _roomEvents = null;
         _SafeStr_6723 = null;
         _SafeStr_6806 = null;
         _selectionCache = null;
         _disposed = true;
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
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6035 = "_-I22"
 * @identifier _SafeCls_6156 = "_-Sv"
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafeCls_6460 = "_-u1K"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6632 = "_-81Y"
 * @identifier _SafeStr_6723 = "_-T1m"
 * @identifier _SafeStr_6806 = "_-qs"
 * @identifier _SafeStr_7221 = "_-6L"
 * @identifier _SafeStr_8412 = "_-cI"
 * @identifier _SafeStr_9092 = "_-71M"
 * @identifier _SafeStr_9530 = "_-71h"
 * @identifier _SafeStr_9944 = "_-D8"
 */
