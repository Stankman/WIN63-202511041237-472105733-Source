package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.ui.widget.events.BreedingRarityCategoryData;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class ConfirmPetBreedingView implements _SafeCls_47, _SafeCls_5993
   {
      
      private static const ELEM_LIST:String = "element_list";
      
      private static const PREVIEW_LIST:String = "preview_list";
      
      private static const ELEM_PET1_ITEMLIST:String = "pet1_itemlist";
      
      private static const ELEM_PET2_ITEMLIST:String = "pet2_itemlist";
      
      private static const _SafeStr_10290:String = "description";
      
      private static const ELEM_REQUEST:String = "request";
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10289:String = "save_button";
      
      private static const _SafeStr_10304:String = "accept_button";
      
      private static const _SafeStr_10389:String = "cancel_button";
      
      private static const _SafeStr_10260:String = "ok_button";
      
      private static const BUTTON_LIST:String = "button_list";
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_6541:AvatarInfoWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_7822:_SafeCls_58;
      
      private var _SafeStr_8627:int;
      
      private var _SafeStr_8095:int;
      
      private var _SafeStr_2444:_SafeCls_6113;
      
      private var _petData2:_SafeCls_6113;
      
      private var _SafeStr_10556:Boolean = false;
      
      private var _stuffId:int;
      
      private var _SafeStr_2790:Array;
      
      private var _SafeStr_9637:int;
      
      public function ConfirmPetBreedingView(param1:AvatarInfoWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_6541.assets;
         _SafeStr_7822 = new _SafeCls_58();
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_2472 = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7822 != null)
         {
            _SafeStr_7822.dispose();
         }
         _SafeStr_7822 = null;
      }
      
      public function get requestRoomObjectId() : int
      {
         return _SafeStr_8627;
      }
      
      public function get targetRoomObjectId() : int
      {
         return _SafeStr_8095;
      }
      
      public function open(param1:int, param2:int, param3:int, param4:Array, param5:int, param6:int, param7:int) : void
      {
         _SafeStr_8627 = param1;
         _SafeStr_8095 = param2;
         _SafeStr_2444 = _SafeStr_6541.handler.roomSession.userDataManager.getUserDataByIndex(param1);
         _petData2 = _SafeStr_6541.handler.roomSession.userDataManager.getUserDataByIndex(param2);
         _SafeStr_2444.petLevel = param6;
         _petData2.petLevel = param7;
         _SafeStr_2790 = param4;
         _SafeStr_9637 = param5;
         _stuffId = param3;
         setWindowContent();
         _window.visible = true;
      }
      
      private function resolvePreviewImage(param1:String, param2:String, param3:int = 64) : BitmapData
      {
         var _loc8_:BitmapData = null;
         var _loc7_:int = 0;
         var _loc4_:PetFigureData = new PetFigureData(param1);
         var _loc6_:_SafeCls_6123 = _SafeStr_6541.handler.roomEngine.getPetImage(_loc4_.typeId,_loc4_.paletteId,_loc4_.color,new Vector3d(90),param3,this,true,0,_loc4_.customParts,"std");
         if(_loc6_ != null)
         {
            _loc7_ = _loc6_.id;
            if(_loc7_ > 0)
            {
               _SafeStr_7822.add(_loc7_,param2);
            }
            _loc8_ = _loc6_.data;
         }
         return _loc8_;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc3_:String = _SafeStr_7822.getValue(param1);
         if(_loc3_ != null)
         {
            updatePreviewImage(param2,_loc3_);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setWindowContent() : void
      {
         var _loc8_:IItemListWindow = null;
         var _loc1_:PetFigureData = null;
         var _loc5_:_SafeCls_6139 = null;
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.title","name",_SafeStr_2444.name);
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.pet1.name","name",_SafeStr_2444.name);
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.pet2.name","name",_petData2.name);
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.pet1.description","name",_SafeStr_2444.ownerName);
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.pet2.description","name",_petData2.ownerName);
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.pet1.level","level",_SafeStr_2444.petLevel.toString());
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.pet2.level","level",_petData2.petLevel.toString());
         _SafeStr_6541.localizations.registerParameter("breedpets.widget.request","name",_petData2.ownerName);
         if(!_window)
         {
            _window = _windowManager.buildFromXML(_assets.getAssetByName("confirm_pet_breeding_xml").content as XML) as _SafeCls_6138;
            addClickListener("header_button_close");
         }
         _window.center();
         _window.visible = true;
         addClickListener("save_button");
         addClickListener("cancel_button");
         enable();
         var _loc6_:BitmapData = resolvePreviewImage(_SafeStr_2444.figure,"preview_image");
         updatePreviewImage(_loc6_ ?? new BitmapData(10,10),"preview_image");
         _loc6_ = resolvePreviewImage(_petData2.figure,"preview_image2");
         updatePreviewImage(_loc6_ ?? new BitmapData(10,10),"preview_image2");
         var _loc4_:_SafeCls_6139 = _windowManager.buildFromXML(_assets.getAssetByName("pet_breeding_pet_preview_xml").content as XML) as _SafeCls_6139;
         var _loc2_:int = 1;
         for each(var _loc3_ in _SafeStr_2790)
         {
            _SafeStr_6541.localizations.registerParameter("breedpets.confirmation.widget.raritycategory." + _loc2_,"percent",_loc3_.chance.toString());
            _loc8_ = _window.findChildByName("breeds" + _loc2_) as IItemListWindow;
            _loc8_.removeListItems();
            for each(var _loc7_ in _loc3_.breeds)
            {
               _loc1_ = new PetFigureData([_SafeStr_9637,_loc7_].join(" "));
               _loc5_ = _loc4_.clone() as _SafeCls_6139;
               _loc5_.name = "breed." + _loc7_;
               _loc5_.bitmap = new BitmapData(_loc5_.width,_loc5_.height,true,16777215);
               if(_loc8_)
               {
                  _loc8_.addListItem(_loc5_);
               }
               _loc6_ = resolvePreviewImage(_loc1_.figureString,_loc5_.name,64);
               updatePreviewImage(_loc6_ ?? new BitmapData(25,25,true,16777215),_loc5_.name);
            }
            _loc2_++;
         }
         arrangeListItems();
         (_window.findChildByName("puppy.name.input") as ITextFieldWindow).setSelection(0,0);
         _window.invalidate();
      }
      
      private function arrangeListItems() : void
      {
         arrangeListItem("button_list");
         arrangeListItem("pet1_itemlist");
         arrangeListItem("pet2_itemlist");
         arrangeListItem("preview_list");
         arrangeListItem("element_list");
         _window.resizeToFitContent();
      }
      
      private function arrangeListItem(param1:String) : void
      {
         var _loc2_:IItemListWindow = _window.findChildByName(param1) as IItemListWindow;
         if(_loc2_ != null)
         {
            _loc2_.arrangeListItems();
         }
      }
      
      private function updatePreviewImage(param1:BitmapData, param2:String) : void
      {
         if(!_window || !param1)
         {
            return;
         }
         var _loc4_:_SafeCls_6139 = _window.findChildByName(param2) as _SafeCls_6139;
         _loc4_.bitmap = new BitmapData(_loc4_.width,_loc4_.height,true,16777215);
         var _loc3_:Point = new Point((_loc4_.width - param1.width) / 2,(_loc4_.height - param1.height) / 2);
         _loc4_.bitmap.copyPixels(param1,param1.rect,_loc3_,null,null,true);
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function disable() : void
      {
         enableElement("description",false,false);
         enableElement("request",false,false);
         enableElement("cancel_button",false,true);
         enableElement("description",false,true);
         enableElement("save_button",false,true);
      }
      
      public function enable() : void
      {
         enableElement("description",false,false);
         enableElement("request",false,false);
         enableElement("cancel_button",true,true);
         enableElement("description",true,true);
         enableElement("save_button",true,true);
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function enableElement(param1:String, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc4_ != null)
         {
            _loc4_.visible = param3;
            if(param2)
            {
               _loc4_.enable();
            }
            else
            {
               _loc4_.disable();
            }
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               _SafeStr_6541.cancelPetBreeding(_stuffId);
               close();
               break;
            case "ok_button":
               disable();
               break;
            case "save_button":
               var _loc2_:String = _window.findChildByName("puppy.name.input").caption;
               if(null.length == 0)
               {
                  _windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.name.required.head}","${breedpets.confirmation.alert.name.required.desc}");
                  break;
               }
               _SafeStr_6541.confirmPetBreeding(_stuffId,null,_SafeStr_2444.webID,_petData2.webID);
               disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2444 = "_-S1P"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2790 = "_-91I"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7822 = "_-ED"
 * @identifier _SafeStr_8095 = "_-114"
 * @identifier _SafeStr_8627 = "_-Jq"
 * @identifier _SafeStr_9637 = "_-026"
 * @identifier _SafeStr_10260 = "_-L2d"
 * @identifier _SafeStr_10289 = "_-M1x"
 * @identifier _SafeStr_10290 = "_-S3"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10304 = "_-o1m"
 * @identifier _SafeStr_10389 = "_-94"
 * @identifier _SafeStr_10556 = "_-T5"
 */
