package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.events.RoomObjectWidgetRequestEvent;
   
   public class _SafeCls_6026 extends FurnitureGuildCustomizedLogic
   {
      
      public function _SafeCls_6026()
      {
         super();
      }
      
      override protected function openContextMenu() : void
      {
      }
      
      override protected function updateGuildId(param1:String) : void
      {
         super.updateGuildId(param1);
         object.getModelController().setString("furniture_internal_link","groupforum/" + param1);
      }
      
      override public function useObject() : void
      {
         if(eventDispatcher != null && object != null)
         {
            eventDispatcher.dispatchEvent(new RoomObjectWidgetRequestEvent("ROWRE_INTERNAL_LINK",object));
         }
         super.useObject();
      }
      
      override public function getEventTypes() : Array
      {
         return getAllEventTypes(super.getEventTypes(),["ROWRE_INTERNAL_LINK"]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6026 = "_-z1y"
 */
