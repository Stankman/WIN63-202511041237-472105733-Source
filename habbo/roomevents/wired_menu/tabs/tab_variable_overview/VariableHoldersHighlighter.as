package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.room._SafeCls_4289;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.RoomObjectHighLighter;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectController;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.utils.Dictionary;
   
   public class VariableHoldersHighlighter implements _SafeCls_47, _SafeCls_75
   {
      
      private var _disposed:Boolean;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7582:Dictionary;
      
      private var _SafeStr_7560:Dictionary;
      
      private var _SafeStr_3352:Array;
      
      private var _SafeStr_7657:Vector.<VariableInfoBubbleView>;
      
      private var _SafeStr_7131:_SafeCls_58;
      
      public function VariableHoldersHighlighter(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _SafeStr_7582 = new Dictionary();
         _SafeStr_7560 = new Dictionary();
         _SafeStr_7657 = new Vector.<VariableInfoBubbleView>();
         _SafeStr_7131 = new _SafeCls_58();
         var _loc2_:GlowFilter = new GlowFilter(12318714,1,4,4,4,1,true,false);
         var _loc3_:ColorMatrixFilter = new ColorMatrixFilter([0.9,0,0,0,0,0,1,0,0,40,0,0,1,0,80,0,0,0,0.85,0]);
         _SafeStr_3352 = [_loc3_,_loc2_];
         _roomEvents.roomEngine.events.addEventListener("REOE_REMOVED",onRoomObjectRemoved);
      }
      
      public function highlightObject(param1:int, param2:String) : void
      {
         if(param1 in _SafeStr_7582)
         {
            var _loc4_:String = _SafeStr_7582[param1];
            if(_loc4_ == param2)
            {
               return;
            }
            var _loc3_:Boolean = false;
         }
         var _loc5_:IRoomObject = getFurniRoomObject(param1);
         if(_loc5_ == null)
         {
            return;
         }
         setFurniObjectHighlightAndValue(true,_loc5_,param2);
         _SafeStr_7582[param1] = param2;
      }
      
      public function highlightUser(param1:int, param2:String) : void
      {
         if(param1 in _SafeStr_7560)
         {
            var _loc5_:String = _SafeStr_7560[param1];
            if(_loc5_ == param2)
            {
               return;
            }
            var _loc4_:Boolean = false;
         }
         var _loc3_:_SafeCls_6113 = _roomEvents.roomSession.userDataManager.getUserDataByIndex(param1);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc6_:IRoomObject = getUserRoomObject(param1);
         if(_loc6_ == null)
         {
            return;
         }
         if(_loc3_.type == 2)
         {
            setFurniObjectHighlightAndValue(true,_loc6_,param2);
         }
         else
         {
            setUserObjectHighlightAndValue(true,_loc6_,param2);
         }
         _SafeStr_7560[param1] = param2;
      }
      
      public function removeRemovedHolders(param1:Dictionary, param2:Dictionary) : void
      {
         var _loc6_:int = 0;
         var _loc7_:IRoomObject = null;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_6113 = null;
         var _loc4_:Vector.<int> = new Vector.<int>();
         for(_loc6_ in _SafeStr_7582)
         {
            if(!(_loc6_ in param1))
            {
               _loc7_ = getFurniRoomObject(_loc6_);
               if(_loc7_ != null)
               {
                  removeFurniObjectHighlightAndValue(_loc7_);
                  RoomObjectHighLighter.removeFiltersFromFurni(_loc7_,_SafeStr_3352);
               }
               _loc4_.push(_loc6_);
            }
         }
         for each(_loc6_ in _loc4_)
         {
            delete _SafeStr_7582[_loc6_];
         }
         _loc4_ = new Vector.<int>();
         for(_loc5_ in _SafeStr_7560)
         {
            if(!(_loc5_ in param2))
            {
               _loc7_ = getUserRoomObject(_loc5_);
               _loc3_ = _roomEvents.roomSession.userDataManager.getUserDataByIndex(_loc5_);
               if(_loc7_ != null && _loc3_ != null)
               {
                  if(_loc3_.type == 2)
                  {
                     removeFurniObjectHighlightAndValue(_loc7_);
                  }
                  else
                  {
                     removeUserObjectHighlightAndValue(_loc7_);
                  }
               }
               _loc4_.push(_loc5_);
            }
         }
         for each(_loc5_ in _loc4_)
         {
            delete _SafeStr_7560[_loc5_];
         }
      }
      
      private function setFurniObjectHighlightAndValue(param1:Boolean, param2:IRoomObject, param3:String) : void
      {
         if(param1)
         {
            RoomObjectHighLighter.addFiltersToFurni(param2,_SafeStr_3352);
         }
         updateBubbleForObject(param2,param3);
      }
      
      private function setUserObjectHighlightAndValue(param1:Boolean, param2:IRoomObject, param3:String) : void
      {
         if(param1)
         {
            IRoomObjectController(param2).getModelController().setNumber("figure_highlight_variable_holder",1);
         }
         updateBubbleForObject(param2,param3,true);
      }
      
      private function onRoomObjectRemoved(param1:RoomEngineObjectEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:VariableInfoBubbleView = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_7131.length)
         {
            _loc2_ = _SafeStr_7131.getWithIndex(_loc3_);
            if(_loc2_.objectId == param1.objectId && _loc2_.category == param1.category)
            {
               _SafeStr_7131.remove(_SafeStr_7131.getKey(_loc3_));
               _loc2_.setInactive();
               _SafeStr_7657.push(_loc2_);
            }
            _loc3_ += 1;
         }
      }
      
      private function updateBubbleForObject(param1:IRoomObject, param2:String, param3:Boolean = false) : void
      {
         var _loc4_:VariableInfoBubbleView = _SafeStr_7131.getValue(param1);
         if(param2 == null && _loc4_ != null)
         {
            recycleBubbleForObject(param1);
         }
         else if(param2 != null && _loc4_ != null)
         {
            _loc4_.updateValue(param2);
         }
         else if(param2 != null && _loc4_ == null)
         {
            reuseOrCreateBubble(param2,param1,param1.getId(),roomEngineServices.getRoomObjectCategory(param1.getType()),param3);
         }
      }
      
      private function get roomEngineServices() : _SafeCls_4289
      {
         return _roomEvents.roomEngine as _SafeCls_4289;
      }
      
      private function removeFurniObjectHighlightAndValue(param1:IRoomObject) : void
      {
         RoomObjectHighLighter.removeFiltersFromFurni(param1,_SafeStr_3352);
         recycleBubbleForObject(param1);
      }
      
      private function removeUserObjectHighlightAndValue(param1:IRoomObject) : void
      {
         IRoomObjectController(param1).getModelController().setNumber("figure_highlight_variable_holder",0);
         recycleBubbleForObject(param1);
      }
      
      private function recycleBubbleForObject(param1:IRoomObject) : void
      {
         var _loc2_:VariableInfoBubbleView = _SafeStr_7131.remove(param1);
         if(_loc2_ != null)
         {
            _loc2_.setInactive();
            _SafeStr_7657.push(_loc2_);
         }
      }
      
      private function reuseOrCreateBubble(param1:String, param2:IRoomObject, param3:int, param4:int, param5:Boolean) : VariableInfoBubbleView
      {
         var _loc6_:VariableInfoBubbleView = null;
         if(_SafeStr_7657.length > 0)
         {
            _loc6_ = _SafeStr_7657.pop();
         }
         else
         {
            _loc6_ = new VariableInfoBubbleView(_roomEvents);
         }
         _SafeStr_7131.add(param2,_loc6_);
         _loc6_.setActive(param1,param3,param4,param5);
         return _loc6_;
      }
      
      public function clear() : void
      {
         var _loc1_:Dictionary = new Dictionary();
         removeRemovedHolders(_loc1_,_loc1_);
      }
      
      private function getFurniRoomObject(param1:int) : IRoomObject
      {
         if(param1 < 0)
         {
            param1 = -param1;
            return _roomEvents.roomEngine.getRoomObject(_roomEvents.roomId,param1,20);
         }
         return _roomEvents.roomEngine.getRoomObject(_roomEvents.roomId,param1,10);
      }
      
      private function getUserRoomObject(param1:int) : IRoomObject
      {
         return _roomEvents.roomEngine.getRoomObject(_roomEvents.roomId,param1,100);
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_7131)
         {
            _loc2_.update(param1);
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(_disposed)
         {
            return;
         }
         clear();
         _roomEvents.roomEngine.events.removeEventListener("REOE_REMOVED",onRoomObjectRemoved);
         for each(_loc1_ in _SafeStr_7657)
         {
            _loc1_.dispose();
         }
         for each(_loc1_ in _SafeStr_7131.getValues())
         {
            _loc1_.dispose();
         }
         _SafeStr_7657 = null;
         _SafeStr_7131 = null;
         _SafeStr_7582 = null;
         _SafeStr_7560 = null;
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
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_4289 = "_-HS"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeStr_3352 = "_-81C"
 * @identifier _SafeStr_7131 = "_-6W"
 * @identifier _SafeStr_7560 = "_-vG"
 * @identifier _SafeStr_7582 = "_-Wt"
 * @identifier _SafeStr_7657 = "_-i1X"
 */
