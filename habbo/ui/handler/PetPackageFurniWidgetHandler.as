package com.sulake.habbo.ui.handler
{
   import _SafePkg_1391._SafeCls_1976;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.events.RoomSessionPetPackageEvent;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetPackageUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenPetPackageMessage;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class PetPackageFurniWidgetHandler implements IRoomWidgetHandler, _SafeCls_5993
   {
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_2599:int = -1;
      
      public function PetPackageFurniWidgetHandler()
      {
         super();
      }
      
      public function get type() : String
      {
         return "RWE_FURNI_PET_PACKAGE_WIDGET";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWOPPM_OPEN_PET_PACKAGE"];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         var _loc2_:RoomWidgetOpenPetPackageMessage = null;
         var _loc3_:* = param1.type;
         if("RWOPPM_OPEN_PET_PACKAGE" === _loc3_)
         {
            _loc2_ = param1 as RoomWidgetOpenPetPackageMessage;
            if(_container != null && _container.roomSession != null)
            {
               _container.roomSession.sendOpenPetPackageMessage(_loc2_.objectId,_loc2_.name);
            }
         }
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RSOPPE_OPEN_PET_PACKAGE_REQUESTED","RSOPPE_OPEN_PET_PACKAGE_RESULT"];
      }
      
      public function processEvent(param1:Event) : void
      {
         var _loc5_:RoomSessionPetPackageEvent = null;
         if(param1 == null)
         {
            return;
         }
         if(_container != null && _container.events != null && param1 != null)
         {
            switch(param1.type)
            {
               case "RSOPPE_OPEN_PET_PACKAGE_REQUESTED":
                  _loc5_ = param1 as RoomSessionPetPackageEvent;
                  _SafeStr_2599 = _loc5_.objectId;
                  var _loc4_:BitmapData = getPetImage(_loc5_.figureData);
                  var _loc6_:int = _loc5_.figureData?.typeId;
                  var _loc3_:RoomWidgetPetPackageUpdateEvent = new RoomWidgetPetPackageUpdateEvent("RWOPPUE_OPEN_PET_PACKAGE_REQUESTED",_SafeStr_2599,null,-1,null,0);
                  _container.events.dispatchEvent(null);
                  break;
               case "RSOPPE_OPEN_PET_PACKAGE_RESULT":
                  _loc5_ = param1 as RoomSessionPetPackageEvent;
                  _SafeStr_2599 = _loc5_.objectId;
                  var _loc2_:int = _loc5_.nameValidationStatus;
                  var _loc7_:String = _loc5_.nameValidationInfo;
                  _loc3_ = new RoomWidgetPetPackageUpdateEvent("RWOPPUE_OPEN_PET_PACKAGE_RESULT",_SafeStr_2599,null,0,null,-1);
                  _container.events.dispatchEvent(null);
            }
         }
      }
      
      public function update() : void
      {
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
         _container = null;
         _SafeStr_2599 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc3_:RoomWidgetPetPackageUpdateEvent = new RoomWidgetPetPackageUpdateEvent("RWOPPUE_OPEN_PET_PACKAGE_UPDATE_PET_IMAGE",_SafeStr_2599,param2,-1,null,-1);
         _container.events.dispatchEvent(_loc3_);
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function getPetImage(param1:_SafeCls_1976) : BitmapData
      {
         if(param1 != null)
         {
            var _loc2_:uint = parseInt(param1.color,16);
            var _loc3_:uint = 0;
            var _loc4_:_SafeCls_6123 = _container.roomEngine.getPetImage(param1.typeId,param1.paletteId,0,new Vector3d(90),64,this,true,0);
            if(_loc4_ != null)
            {
               return null.data;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1976 = "_-D24"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2599 = "_-b1d"
 */
