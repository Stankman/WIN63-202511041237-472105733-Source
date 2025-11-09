package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class NestBreedingSuccessView implements _SafeCls_47, _SafeCls_5993
   {
      
      private static const _SafeStr_10296:String = "header_button_close";
      
      private static const _SafeStr_10389:String = "cancel_button";
      
      private static const _SafeStr_10260:String = "button.ok";
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_6541:AvatarInfoWidget;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_2444:_SafeCls_6113;
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_7822:_SafeCls_58;
      
      private var _SafeStr_2736:int;
      
      public function NestBreedingSuccessView(param1:AvatarInfoWidget)
      {
         super();
         _SafeStr_6541 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_6541.assets;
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
      }
      
      public function open(param1:int, param2:int) : void
      {
         _SafeStr_2601 = param1;
         _SafeStr_2444 = _SafeStr_6541.handler.roomSession.userDataManager.getUserDataByIndex(param1);
         if(_SafeStr_2444 == null)
         {
            _SafeCls_48.log("Couldn\'t find the correct pet.");
            return;
         }
         _SafeStr_2736 = param2;
         setWindowContent();
         _window.visible = true;
      }
      
      private function setWindowContent() : void
      {
         if(!_window)
         {
            _window = _windowManager.buildFromXML(_assets.getAssetByName("nestBreedingSuccess_xml").content as XML) as _SafeCls_6138;
            addClickListener("header_button_close");
         }
         _window.center();
         _window.visible = true;
         addClickListener("button.ok");
         _window.findChildByName("pet.name").caption = _SafeStr_2444.name;
         _window.findChildByName("pet.raritycategory").caption = "${breedpets.nestbreeding.success.raritycategory." + _SafeStr_2736 + "}";
         var _loc1_:BitmapData = resolvePreviewImage(_SafeStr_2444.figure,"pet_image");
         updatePreviewImage(_loc1_ ?? new BitmapData(10,10),"pet_image");
         _window.invalidate();
      }
      
      public function close() : void
      {
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         var _loc2_:_SafeCls_5959 = _window.findChildByName(param1);
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseClick);
         }
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel_button":
               close();
               break;
            case "button.ok":
               close();
         }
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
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
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_2736 = "_-31E"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7822 = "_-ED"
 * @identifier _SafeStr_10260 = "_-L2d"
 * @identifier _SafeStr_10296 = "_-dJ"
 * @identifier _SafeStr_10389 = "_-94"
 */
