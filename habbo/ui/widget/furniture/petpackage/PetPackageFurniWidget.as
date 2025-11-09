package com.sulake.habbo.ui.widget.furniture.petpackage
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetPackageUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenPetPackageMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   
   public class PetPackageFurniWidget extends RoomWidgetBase
   {
      
      private static const GNOME_SPECIES_TYPE_ID:int = 26;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_3609:int = -1;
      
      private var _SafeStr_2599:int = -1;
      
      private var _SafeStr_7175:BitmapData;
      
      private var _SafeStr_7772:Boolean = false;
      
      public function PetPackageFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function dispose() : void
      {
         hideInterface();
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWOPPUE_OPEN_PET_PACKAGE_REQUESTED",onObjectUpdate);
         param1.addEventListener("RWOPPUE_OPEN_PET_PACKAGE_RESULT",onObjectUpdate);
         param1.addEventListener("RWOPPUE_OPEN_PET_PACKAGE_UPDATE_PET_IMAGE",onObjectUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWOPPUE_OPEN_PET_PACKAGE_REQUESTED",onObjectUpdate);
         param1.removeEventListener("RWOPPUE_OPEN_PET_PACKAGE_RESULT",onObjectUpdate);
         param1.removeEventListener("RWOPPUE_OPEN_PET_PACKAGE_UPDATE_PET_IMAGE",onObjectUpdate);
         super.unregisterUpdateEvents(param1);
      }
      
      private function onObjectUpdate(param1:RoomWidgetPetPackageUpdateEvent) : void
      {
         var nameValidationStatus:int;
         var nameValidationInfo:String;
         var error:String;
         var resultMessage:String;
         var event:RoomWidgetPetPackageUpdateEvent = param1;
         switch(event.type)
         {
            case "RWOPPUE_OPEN_PET_PACKAGE_REQUESTED":
               hideInterface();
               _SafeStr_2599 = event.objectId;
               _SafeStr_7175 = event.image;
               _SafeStr_3609 = event.typeId;
               showInterface();
               showPetImage();
               break;
            case "RWOPPUE_OPEN_PET_PACKAGE_RESULT":
               if(!_SafeStr_7772)
               {
                  return;
               }
               _SafeStr_7772 = false;
               nameValidationStatus = event.nameValidationStatus;
               nameValidationInfo = event.nameValidationInfo;
               switch(nameValidationStatus)
               {
                  case 0:
                     hideInterface();
                     return;
                  case 1:
                     error = "long";
                     break;
                  case 2:
                     error = "short";
                     break;
                  case 3:
                     error = "chars";
                     break;
                  default:
                     error = "bobba";
               }
               resultMessage = constructErrorMessage(error,nameValidationInfo);
               windowManager.alert("${widgets.petpackage.alert.petname.title}",resultMessage,0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
               break;
            case "RWOPPUE_OPEN_PET_PACKAGE_UPDATE_PET_IMAGE":
               if(event.objectId != _SafeStr_2599)
               {
                  return;
               }
               _SafeStr_7175 = event.image;
               showPetImage();
         }
      }
      
      private function constructErrorMessage(param1:String, param2:String) : String
      {
         var _loc3_:String = "catalog.alert.petname." + param1;
         var _loc5_:String = _loc3_ + ".additionalInfo";
         localizations.registerParameter(_loc5_,"additional_info",param2);
         var _loc6_:* = localizations.getLocalization(_loc3_);
         var _loc4_:String = localizations.getLocalization(_loc5_);
         if(param2 != null && param2.length > 0 && _loc4_ != null && _loc4_.length > 0)
         {
            _loc6_ = _loc4_;
         }
         return _loc6_;
      }
      
      private function hideInterface() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_2599 = -1;
         _SafeStr_7772 = false;
         _SafeStr_7175 = null;
      }
      
      private function showInterface() : void
      {
         if(_SafeStr_2599 < 0)
         {
            return;
         }
         var _loc3_:IAsset = _SafeStr_7175 != null ? assets.getAssetByName("petpackage") : assets.getAssetByName("petpackage_new");
         var _loc1_:XmlAsset = XmlAsset(_loc3_);
         if(_loc1_ == null)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _window = windowManager.buildFromXML(XML(_loc1_.content)) as _SafeCls_6138;
         _window.center();
         var _loc4_:_SafeCls_5959 = _window.header.findChildByTag("close");
         if(_loc4_)
         {
            _loc4_.addEventListener("WME_CLICK",onWindowClose);
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("pick_name");
         _loc2_ = _window.findChildByName("cancel");
         _window.addEventListener("WME_CLICK",onMouseEvent);
         showPetImage();
      }
      
      private function showPetImage() : void
      {
         if(_SafeStr_7175 == null || _window == null)
         {
            return;
         }
         var _loc1_:_SafeCls_6139 = _window.findChildByName("pet_image") as _SafeCls_6139;
         if(_loc1_ != null)
         {
            _loc1_.bitmap = new BitmapData(_loc1_.width,_loc1_.height,true,0);
            var _loc2_:Point = new Point((_loc1_.width - _SafeStr_7175.width) / 2,(_loc1_.height - _SafeStr_7175.height) / 2);
            _loc1_.bitmap.copyPixels(_SafeStr_7175,_SafeStr_7175.rect,null);
         }
      }
      
      private function onWindowClose(param1:_SafeCls_5966) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideInterface();
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_5959 = param1.target as _SafeCls_5959;
         var _loc3_:String = _loc2_.name;
         switch(_loc3_)
         {
            case "pick_name":
               sendOpenPetPackage();
               break;
            case "cancel":
               hideInterface();
         }
      }
      
      private function sendOpenPetPackage() : void
      {
         var name:String;
         var message:RoomWidgetOpenPetPackageMessage;
         if(_SafeStr_7772 || _SafeStr_2599 == -1)
         {
            return;
         }
         name = getName();
         if(name == null || name.length < 1)
         {
            windowManager.alert("${widgets.petpackage.alert.petname.title}","${catalog.alert.petname.short}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
            {
               param1.dispose();
            });
            return;
         }
         if(messageListener != null)
         {
            _SafeStr_7772 = true;
            message = new RoomWidgetOpenPetPackageMessage("RWOPPM_OPEN_PET_PACKAGE",_SafeStr_2599,name);
            messageListener.processWidgetMessage(message);
         }
      }
      
      private function getName() : String
      {
         var _loc1_:ITextFieldWindow = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("input") as ITextFieldWindow;
            if(_loc1_)
            {
               return _loc1_.text;
            }
         }
         return null;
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
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_3609 = "_-71G"
 * @identifier _SafeStr_7175 = "_-h1m"
 * @identifier _SafeStr_7772 = "_-F1F"
 */
