package com.sulake.habbo.ui.widget.camera
{
   import _SafePkg_2117.JSON;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_914;
   import com.sulake.habbo.tracking.HabboTracking;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class CameraViewFinder implements _SafeCls_75
   {
      
      private static const _SafeStr_10463:Number = 350;
      
      private static const NUMBER_OF_SLOTS:int = 5;
      
      private static var _SafeStr_8955:Boolean = false;
      
      private static var _SafeStr_6800:Vector.<CameraSlotData> = new Vector.<CameraSlotData>(5);
      
      private static var _SafeStr_9285:Vector.<_SafeCls_914> = new Vector.<_SafeCls_914>(5);
      
      private var _SafeStr_6541:CameraWidget;
      
      private var _window:_SafeCls_5986;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6725:_SafeCls_6139;
      
      private var _flash:_SafeCls_6139;
      
      private var _imageWidth:int;
      
      private var _SafeStr_9753:int;
      
      private var _SafeStr_9347:Boolean = false;
      
      private var _SafeStr_6652:int = 0;
      
      private var _isLoadingFromCache:Boolean = false;
      
      private var _imageLoader:Loader;
      
      private var _flashStartTime:uint = 0;
      
      public function CameraViewFinder(param1:CameraWidget)
      {
         super();
         _SafeStr_6541 = param1;
         openViewFinder();
         _SafeStr_6652 = 0;
         while(_SafeStr_6652 < 5)
         {
            clearCurrentSlot(true);
            _SafeStr_6652 = _SafeStr_6652 + 1;
         }
         _SafeStr_6652 = 0;
         var _loc3_:Boolean = getFromMemoryCache();
         if(_loc3_)
         {
            var _loc2_:_SafeCls_5959 = _window.findChildByName("slot_container");
            null.visible = true;
         }
         setMode(false);
         setActiveSlot(0);
         _flash = _window.findChildByName("flash") as _SafeCls_6139;
         _flash.bitmap = new BitmapData(_flash.width,_flash.height,false,16777215);
         _flash.visible = false;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _flash = null;
         _SafeStr_6725 = null;
         _SafeStr_6541.component.removeUpdateReceiver(this);
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function openViewFinder() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeStr_6541.getXmlWindow("camera_interface") as _SafeCls_5986;
         _window.center();
         _window.visible = false;
         _SafeStr_6725 = _window.findChildByName("image") as _SafeCls_6139;
         _imageWidth = _SafeStr_6725.width;
         _SafeStr_9753 = _SafeStr_6725.height;
         _SafeStr_6725.visible = true;
         _window.procedure = windowProcedure;
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_9347)
         {
            return;
         }
         if(_SafeStr_6725.bitmap == null)
         {
            _SafeStr_6725.bitmap = new BitmapData(_imageWidth,_SafeStr_9753,false,0);
         }
         _SafeStr_6725.bitmap.fillRect(_SafeStr_6725.bitmap.rect,_SafeStr_6541.handler.roomDesktop.roomBackgroundColor);
         var _loc3_:Matrix = new Matrix();
         var _loc2_:Rectangle = getViewPort();
         _loc3_.translate(-_loc2_.x,-_loc2_.y);
         _SafeStr_6541.snapShotRoomCanvas(_SafeStr_6725.bitmap,_loc3_,false);
         _SafeStr_6725.invalidate();
         if(_flashStartTime > 0)
         {
            updateFlash();
         }
      }
      
      private function updateFlash() : void
      {
         _flash.visible = true;
         var _loc2_:Number = getTimer() - _flashStartTime;
         var _loc1_:Number = (350 - _loc2_) / 350;
         _flash.blend = _loc1_;
         if(_loc2_ > 350)
         {
            _flashStartTime = 0;
            _flash.visible = false;
         }
      }
      
      public function getViewPort() : Rectangle
      {
         var _loc1_:_SafeCls_5959 = _window as _SafeCls_5959;
         return new Rectangle(_window.x + _SafeStr_6725.x,_window.y + _SafeStr_6725.y,_SafeStr_6725.width,_SafeStr_6725.height);
      }
      
      public function toggleVisible(param1:String) : void
      {
         if(_window.visible)
         {
            hide();
         }
         else
         {
            HabboTracking.getInstance().trackEventLog("Stories","camera","stories.camera.opened",param1);
            show();
            setMode(false);
         }
      }
      
      public function show() : void
      {
         _window.visible = true;
         _window.center();
         _SafeStr_6541.component.registerUpdateReceiver(this,100);
      }
      
      public function hide() : void
      {
         _window.visible = false;
         _SafeStr_6541.component.removeUpdateReceiver(this);
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc5_:IStaticBitmapWrapperWindow = null;
         if(param2.name == "button_release")
         {
            _loc5_ = IStaticBitmapWrapperWindow(_window.findChildByName("release_bitmap"));
            switch(param1.type)
            {
               case "WME_DOWN":
                  _loc5_.assetUri = "camera_camera_btn_down";
                  break;
               case "WME_UP":
                  _loc5_.assetUri = "camera_cam_btn_hi";
                  break;
               case "WME_OVER":
                  _loc5_.assetUri = "camera_cam_btn_hi";
                  break;
               case "WME_OUT":
                  _loc5_.assetUri = "camera_camera_btn";
            }
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "header_button_close":
               hide();
               break;
            case "button_editor":
               hide();
               _SafeStr_6541.editPhoto(_SafeStr_6725.bitmap.clone());
               break;
            case "delete_photo_button":
               clearCurrentSlot();
               setMode(false);
               break;
            case "header_button_help":
               _SafeStr_6541.component.context.createLinkEvent("habbopages/camera");
               break;
            case "button_release":
               if(_SafeStr_9347)
               {
                  setMode(false);
                  break;
               }
               _SafeStr_6541.triggetCameraShutterSound();
               var _loc4_:_SafeCls_914 = _SafeStr_6541.handler.collectPhotoData();
               if(_loc4_ != null && Boolean(null.isSendable()))
               {
                  _SafeStr_9285[_SafeStr_6652] = null;
                  addToCurrentSlot(_SafeStr_6725.bitmap.clone());
                  _flashStartTime = getTimer();
                  HabboTracking.getInstance().trackEventLog("Stories","camera","stories.photo.taken");
                  var _loc3_:_SafeCls_5959 = _window.findChildByName("slot_container");
                  null.visible = true;
                  break;
               }
               _SafeStr_6541.windowManager.alert("${generic.alert.title}","${camera.alert.too_much_stuff}",0,null);
         }
         if(param1.target.name.indexOf("cameraButton_") != -1)
         {
            var _loc6_:String = param1.target.name.charAt(param1.target.name.length - 1);
            if(_SafeStr_6800[int(null)].isEmpty)
            {
               setActiveSlot(int(null));
               setMode(false);
               return;
            }
            var _loc7_:CameraSlotData = _SafeStr_6800[int(null)];
            _SafeStr_6725.bitmap = null.image.clone();
            setMode(true);
            setActiveSlot(int(null));
         }
         if(param1.target.name.indexOf("chooseSlotButton_") != -1)
         {
            var _loc8_:int = int(param1.target.name.charAt(param1.target.name.length - 1));
            if(_SafeStr_6800.length < 0)
            {
               return;
            }
            setActiveSlot(0);
            setMode(false);
         }
      }
      
      private function setActiveSlot(param1:int) : void
      {
         (_window.findChildByName("slotImage_" + _SafeStr_6652) as IStaticBitmapWrapperWindow).assetUri = "camera_arrow_gray";
         _SafeStr_6652 = param1;
         (_window.findChildByName("slotImage_" + _SafeStr_6652) as IStaticBitmapWrapperWindow).assetUri = "camera_arrow_green";
         var _loc2_:_SafeCls_5959 = _window.findChildByName("photo_border");
         var _loc4_:_SafeCls_5959 = _window.findChildByName("cameraButton_" + _SafeStr_6652);
         _loc2_.x = _loc4_.x - 1 + _loc4_.parent.x;
         _loc2_.y = _loc4_.y - 3 + _loc4_.parent.y;
         _loc2_.visible = true;
         var _loc3_:_SafeCls_5959 = _window.findChildByName("delete_photo_button");
         _loc3_.y = _loc2_.y;
         _loc3_.x = _loc2_.right - _loc3_.width;
      }
      
      private function setMode(param1:Boolean) : void
      {
         _SafeStr_9347 = param1;
         var _loc3_:_SafeCls_5959 = _window.findChildByName("button_editor");
         var _loc5_:_SafeCls_5959 = _window.findChildByName("camera_crosshair");
         var _loc2_:_SafeCls_5959 = _window.findChildByName("photo_date");
         var _loc7_:_SafeCls_5959 = _window.findChildByName("photo_roomname");
         var _loc6_:_SafeCls_5959 = _window.findChildByName("buyButtonBg");
         _loc2_.visible = _loc7_.visible = false;
         var _loc4_:_SafeCls_5959 = _window.findChildByName("delete_photo_button");
         _loc5_.visible = !param1;
         _loc4_.visible = _loc3_.visible = _loc6_.visible = param1;
      }
      
      private function onPurchaseError(param1:Event) : void
      {
         var _loc2_:Object = null;
         try
         {
            _loc2_ = _SafePkg_2117.JSON.decode(URLLoader(param1.target).data);
            switch(_loc2_.error.code)
            {
               case "PURCHASING_FAILED":
                  _SafeStr_6541.windowManager.alert("Something went wrong","sorry, purhcase failed. We will investigate the issue. #code 1",0,null);
                  break;
               case "MODERATED":
                  _SafeStr_6541.windowManager.alert("Inappropriate text","Your photo caption contained inappropriate words. They were changed to bobba. Please edit the text and try again.",0,null);
                  _SafeStr_6541.changeCaptionFieldText(_loc2_.error.message,true);
            }
         }
         catch(error:Error)
         {
            _SafeStr_6541.windowManager.alert("Something went wrong","sorry, purhcase failed. We will investigate the issue. # code 2",0,null);
         }
      }
      
      private function getFromMemoryCache() : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6800.length)
         {
            if(_SafeStr_6800[_loc2_].isEmpty == false)
            {
               drawImageToSlot(_loc2_,_SafeStr_6800[_loc2_]);
               var _loc1_:Boolean = true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function drawImageToSlot(param1:int, param2:CameraSlotData) : void
      {
         var _loc4_:_SafeCls_6139 = _window.findChildByName("cameraSlot_" + param1) as _SafeCls_6139;
         _loc4_.bitmap = new BitmapData(_loc4_.width,_loc4_.height,false,0);
         var _loc3_:Number = (_loc4_.width - 2) / _imageWidth;
         var _loc5_:Matrix = new Matrix();
         _loc5_.scale(_loc3_,_loc3_);
         var _temp_3:* = _loc5_;
         _loc5_.ty = 1;
         _temp_3.tx = 1;
         _loc4_.bitmap.draw(param2.image,_loc5_,null,null,null,true);
      }
      
      private function getFromLocalCache() : Boolean
      {
         var _loc2_:SharedObject = null;
         try
         {
            _loc2_ = SharedObject.getLocal("camera_image_" + _SafeStr_6652);
         }
         catch(error:Error)
         {
            return false;
         }
         if(_loc2_.size == 0 || !_loc2_.data)
         {
            return false;
         }
         var _loc1_:ByteArray = _loc2_.data.photo as ByteArray;
         if(!_loc1_)
         {
            return false;
         }
         if(!_imageLoader)
         {
            _imageLoader = new Loader();
         }
         _imageLoader.loadBytes(_loc1_);
         _imageLoader.contentLoaderInfo.addEventListener("complete",onImageLoadedFromCache);
         var _loc3_:CameraSlotData = new CameraSlotData();
         _loc3_.setDate(new Date());
         if(int(_loc2_.data.date) > 0)
         {
            _loc3_.setDate(new Date(int(_loc2_.data.date)));
         }
         _SafeStr_6800[_SafeStr_6652] = _loc3_;
         return true;
      }
      
      private function onImageLoadedFromCache(param1:Event) : void
      {
         var _loc2_:BitmapData = new BitmapData(_imageLoader.width,_imageLoader.height,false);
         _loc2_.draw(_imageLoader);
         _SafeStr_6800[_SafeStr_6652].image = _loc2_.clone();
         addToCurrentSlot(_loc2_,false,true);
         if(_SafeStr_6652 < 5 && _isLoadingFromCache)
         {
            getFromLocalCache();
            if(_SafeStr_6652 == 5 - 1)
            {
               _isLoadingFromCache = false;
            }
         }
         else
         {
            _SafeStr_8955 = true;
         }
      }
      
      private function findNextEmptySlotIndex() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_6800.length)
         {
            if(_SafeStr_6800[_loc1_].isEmpty)
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return -1;
      }
      
      private function clearCurrentSlot(param1:Boolean = false) : void
      {
         if(param1 && _SafeStr_6800[_SafeStr_6652] && !_SafeStr_6800[_SafeStr_6652].isEmpty)
         {
            return;
         }
         _SafeStr_6800[_SafeStr_6652] = null;
         addToCurrentSlot(new BitmapData(320,320,false,13816530),true);
         _SafeStr_6725.bitmap = _SafeStr_6800[_SafeStr_6652].image.clone();
         setMode(false);
      }
      
      private function addToCurrentSlot(param1:BitmapData, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:CameraSlotData = new CameraSlotData();
         _loc4_.image = param1;
         if(param2)
         {
            _loc4_.isEmpty = true;
         }
         else
         {
            _loc4_.setDate(new Date());
            _loc4_.isEmpty = false;
         }
         if(!param3 && !param2 || _SafeStr_6800[_SafeStr_6652] == null)
         {
            _SafeStr_6800[_SafeStr_6652] = _loc4_;
         }
         drawImageToSlot(_SafeStr_6652,_loc4_);
         if(!param2)
         {
            _loc5_ = findNextEmptySlotIndex();
            if(_loc5_ >= 0)
            {
               setActiveSlot(_loc5_);
            }
            else if(!_SafeStr_8955 && !param3)
            {
               _SafeStr_6541.windowManager.alert(_SafeStr_6541.localizations.getLocalization("camera.full.header"),_SafeStr_6541.localizations.getLocalization("camera.full.body"),0,null);
               _SafeStr_8955 = true;
            }
         }
      }
      
      public function getRenderRoomMessage() : _SafeCls_914
      {
         return _SafeStr_9285[_SafeStr_6652];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_914 = "_-l1j"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6652 = "_-w1u"
 * @identifier _SafeStr_6725 = "_-P1F"
 * @identifier _SafeStr_6800 = "_-91"
 * @identifier _SafeStr_8955 = "_-D1l"
 * @identifier _SafeStr_9285 = "_-M2H"
 * @identifier _SafeStr_9347 = "_-F1d"
 * @identifier _SafeStr_9753 = "_-ud"
 * @identifier _SafeStr_10463 = "_-eG"
 */
