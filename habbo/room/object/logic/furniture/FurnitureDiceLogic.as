package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectFurnitureActionEvent;
   import com.sulake.room.events.RoomObjectEvent;
   import com.sulake.room.events.RoomSpriteMouseEvent;
   import com.sulake.room.utils.IRoomGeometry;
   
   public class FurnitureDiceLogic extends _SafeCls_5958
   {
      
      private var _SafeStr_8723:Boolean = false;
      
      private var _SafeStr_8848:Boolean = false;
      
      public function FurnitureDiceLogic()
      {
         super();
      }
      
      override public function getEventTypes() : Array
      {
         var _loc1_:Array = ["ROFCAE_DICE_ACTIVATE","ROFCAE_DICE_OFF"];
         return getAllEventTypes(super.getEventTypes(),_loc1_);
      }
      
      override public function initialize(param1:XML) : void
      {
         super.initialize(param1);
         if(param1 == null)
         {
            return;
         }
         var _loc2_:XMLList = param1.allspritesactivate;
         if(_loc2_.length() == 0)
         {
            _SafeStr_8723 = false;
         }
         else
         {
            _SafeStr_8723 = true;
         }
      }
      
      override public function mouseEvent(param1:RoomSpriteMouseEvent, param2:IRoomGeometry) : void
      {
         var _loc3_:RoomObjectEvent = null;
         if(param1 == null || param2 == null)
         {
            return;
         }
         if(object == null)
         {
            return;
         }
         var _loc4_:* = param1.type;
         if("doubleClick" !== _loc4_)
         {
            super.mouseEvent(param1,param2);
         }
         else if(eventDispatcher != null)
         {
            if(_SafeStr_8723)
            {
               if(!_SafeStr_8848 || object.getState(0) == 0 || object.getState(0) == 100)
               {
                  _loc3_ = new RoomObjectFurnitureActionEvent("ROFCAE_DICE_ACTIVATE",object);
                  _SafeStr_8848 = true;
               }
               else
               {
                  _loc3_ = new RoomObjectFurnitureActionEvent("ROFCAE_DICE_OFF",object);
                  _SafeStr_8848 = false;
               }
            }
            else if(param1.spriteTag == "activate" || object.getState(0) == 0 || object.getState(0) == 100)
            {
               _loc3_ = new RoomObjectFurnitureActionEvent("ROFCAE_DICE_ACTIVATE",object);
            }
            else if(param1.spriteTag == "deactivate")
            {
               _loc3_ = new RoomObjectFurnitureActionEvent("ROFCAE_DICE_OFF",object);
            }
            if(_loc3_ != null)
            {
               eventDispatcher.dispatchEvent(_loc3_);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5958 = "_-52w"
 * @identifier _SafeStr_8723 = "_-SL"
 * @identifier _SafeStr_8848 = "_-m1I"
 */
