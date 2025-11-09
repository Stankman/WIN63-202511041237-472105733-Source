package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectWidgetRequestEvent;
   import com.sulake.room.events.RoomObjectEvent;
   
   public class _SafeCls_6010 extends FurnitureMultiStateLogic
   {
      
      public function _SafeCls_6010()
      {
         super();
      }
      
      override public function get contextMenu() : String
      {
         return "MYSTERY_BOX";
      }
      
      override public function getEventTypes() : Array
      {
         return getAllEventTypes(super.getEventTypes(),["ROWRE_MYSTERYBOX_OPEN_DIALOG"]);
      }
      
      override public function useObject() : void
      {
         var _loc1_:RoomObjectEvent = null;
         if(eventDispatcher != null && object != null)
         {
            _loc1_ = new RoomObjectWidgetRequestEvent("ROWRE_MYSTERYBOX_OPEN_DIALOG",object);
            eventDispatcher.dispatchEvent(_loc1_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6010 = "_-s1k"
 */
