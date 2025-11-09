package com.sulake.habbo.ui.widget.furniture.clothingchange
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetClothingChangeUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetClothingChangeMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   import flash.geom.Rectangle;
   
   public class ClothingChangeFurnitureWidget extends RoomWidgetBase
   {
      
      private static const _SafeStr_10927:String = "Boy";
      
      private static const _SafeStr_10334:String = "Girl";
      
      private var _SafeStr_7216:_SafeCls_5986;
      
      private var _SafeStr_2599:int = 0;
      
      private var _SafeStr_3189:int = 0;
      
      private var _SafeStr_2585:int = 0;
      
      public function ClothingChangeFurnitureWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function dispose() : void
      {
         hideGenderSelectionInterface();
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWCCUE_SHOW_GENDER_SELECTION",onUpdate);
         param1.addEventListener("RWCCUE_SHOW_CLOTHING_EDITOR",onUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWCCUE_SHOW_GENDER_SELECTION",onUpdate);
         param1.removeEventListener("RWCCUE_SHOW_CLOTHING_EDITOR",onUpdate);
      }
      
      private function onUpdate(param1:RoomWidgetClothingChangeUpdateEvent) : void
      {
         var _loc2_:* = param1.type;
         if("RWCCUE_SHOW_GENDER_SELECTION" === _loc2_)
         {
            showGenderSelectionInterface(param1);
         }
      }
      
      private function showGenderSelectionInterface(param1:RoomWidgetClothingChangeUpdateEvent) : void
      {
         hideGenderSelectionInterface();
         _SafeStr_2599 = param1.objectId;
         _SafeStr_3189 = param1.objectCategory;
         _SafeStr_2585 = param1.roomId;
         var _loc4_:IAsset = assets.getAssetByName("boygirl");
         var _loc2_:XmlAsset = XmlAsset(_loc4_);
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_7216 = windowManager.createWindow("clothing change gender selection","",4,0,0x8000 | 1 | 0x020000 | 1,new Rectangle(100,100,200,200),null,0) as _SafeCls_5986;
         _SafeStr_7216.buildFromXML(XML(_loc2_.content));
         _SafeStr_7216.addEventListener("WME_CLICK",onGenderSelectionMouseEvent);
         _SafeStr_7216.center();
         var _loc3_:_SafeCls_5959 = _SafeStr_7216.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.procedure = onGenderSelectionWindowClose;
         }
         _loc3_ = _SafeStr_7216.findChildByName("Boy");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onGenderSelectionMouseEvent);
         }
         _loc3_ = _SafeStr_7216.findChildByName("Girl");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onGenderSelectionMouseEvent);
         }
      }
      
      private function hideGenderSelectionInterface() : void
      {
         if(_SafeStr_7216 != null)
         {
            _SafeStr_7216.dispose();
            _SafeStr_7216 = null;
         }
      }
      
      private function onGenderSelectionWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideGenderSelectionInterface();
      }
      
      private function onGenderSelectionMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "Boy":
               requestEditor("M");
               hideGenderSelectionInterface();
               break;
            case "Girl":
               requestEditor("F");
               hideGenderSelectionInterface();
               break;
            case "close":
            case "close_btn":
               hideGenderSelectionInterface();
         }
      }
      
      private function requestEditor(param1:String) : void
      {
         var _loc2_:RoomWidgetClothingChangeMessage = new RoomWidgetClothingChangeMessage("RWCCM_REQUEST_EDITOR",param1,_SafeStr_2599,_SafeStr_3189,_SafeStr_2585);
         messageListener.processWidgetMessage(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3189 = "_-L1E"
 * @identifier _SafeStr_7216 = "_-a1Z"
 * @identifier _SafeStr_10334 = "_-Jf"
 * @identifier _SafeStr_10927 = "_-lN"
 */
