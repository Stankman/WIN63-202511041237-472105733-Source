package com.sulake.habbo.ui.widget.camera
{
   import _SafePkg_474._SafeCls_632;
   import _SafePkg_474._SafeCls_699;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_914;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.quest._SafeCls_4726;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.CameraWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class CameraWidget extends RoomWidgetBase
   {
      
      private var _SafeStr_6578:RoomUI;
      
      private var _SafeStr_7222:CameraViewFinder;
      
      private var _SafeStr_6653:CameraPhotoLab;
      
      public var url:String;
      
      public function CameraWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_53, param5:_SafeCls_52, param6:RoomUI)
      {
         super(param1,param2,param3,param5);
         _SafeStr_6578 = param6;
         this.handler.widget = this;
         _SafeStr_7222 = new CameraViewFinder(this);
         if(roomEngine)
         {
            roomEngine.events.addEventListener("REE_DISPOSED",onRoomDisposed);
            roomEngine.events.addEventListener("REE_ROOM_ZOOMED",onRoomZoomed);
         }
         this.handler.sendInitCameraMessage();
         var _loc7_:_SafeCls_4726 = this.handler.roomDesktop.questEngine;
         if(_loc7_ != null)
         {
            _loc7_.ensureAchievementsInitialized();
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _SafeStr_6578.catalog;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7222)
         {
            _SafeStr_7222.dispose();
            _SafeStr_7222 = null;
         }
         if(_SafeStr_6653)
         {
            _SafeStr_6653.dispose();
            _SafeStr_6653 = null;
         }
         super.dispose();
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return handler ? handler.container : null;
      }
      
      public function get handler() : CameraWidgetHandler
      {
         return _SafeStr_6562 as CameraWidgetHandler;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return container ? container.roomEngine : null;
      }
      
      public function startTakingPhoto(param1:String) : void
      {
         if(roomEngine && roomEngine.getRoomCanvasScale() != 1)
         {
            windowManager.alert(_SafeStr_2157.getLocalization("camera.zoom.missing.header"),_SafeStr_2157.getLocalization("camera.zoom.missing.body"),0,null);
            return;
         }
         if(component.getProperty("camera.effects.enabled") == "true")
         {
            CameraPhotoLab.preloadEffects(_SafeStr_6578.context.configuration.getProperty("image.library.url"),_SafeStr_6578.getProperty("camera.available.effects"),_SafeStr_2157);
         }
         if(_SafeStr_6653)
         {
            _SafeStr_6653.dispose();
         }
         _SafeStr_7222.toggleVisible(param1);
      }
      
      public function get component() : RoomUI
      {
         return _SafeStr_6578;
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_5959
      {
         var _loc5_:IAsset = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_5959 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1 + "_xml");
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc5_ + ", " + windowManager + "!");
            throw e;
         }
         return _loc4_;
      }
      
      private function onRoomDisposed(param1:RoomEngineEvent) : void
      {
         hide();
      }
      
      private function onRoomZoomed(param1:RoomEngineEvent) : void
      {
         if(roomEngine && roomEngine.getRoomCanvasScale() != 1)
         {
            hide();
         }
      }
      
      private function hide() : void
      {
         if(_SafeStr_7222)
         {
            _SafeStr_7222.hide();
         }
         if(_SafeStr_6653)
         {
            _SafeStr_6653.dispose();
         }
      }
      
      public function snapShotRoomCanvas(param1:BitmapData, param2:Matrix, param3:Boolean) : Boolean
      {
         var _loc4_:IRoomSession = container.roomSession;
         return roomEngine.snapshotRoomCanvasToBitmap(_loc4_.roomId,container.getFirstCanvasId(),param1,param2,param3);
      }
      
      public function triggetCameraShutterSound() : void
      {
         container.soundManager.playSound("CAMERA_shutter");
      }
      
      public function editPhoto(param1:BitmapData) : void
      {
         _SafeStr_6653 = new CameraPhotoLab(this);
         _SafeStr_6653.openPhotoLab(param1);
      }
      
      public function changeCaptionFieldText(param1:String, param2:Boolean = false) : void
      {
         if(_SafeStr_6653)
         {
            _SafeStr_6653.setCaptionText(param1);
            if(param2)
            {
               _SafeStr_6653.show();
               _SafeStr_6653.closePurchaseConfirmation();
            }
         }
      }
      
      public function getViewPort() : Rectangle
      {
         if(_SafeStr_7222)
         {
            return _SafeStr_7222.getViewPort();
         }
         return new Rectangle(0,0,0,0);
      }
      
      public function purchaseSuccessful() : void
      {
         if(_SafeStr_6653)
         {
            _SafeStr_6653.animateSuccessfulPurchase();
         }
      }
      
      public function setRenderedPhotoUrl(param1:String) : void
      {
         if(_SafeStr_6653)
         {
            _SafeStr_6653.setRenderedPhotoUrl(param1);
         }
      }
      
      public function publishingStatus(param1:_SafeCls_632) : void
      {
         if(_SafeStr_6653)
         {
            _SafeStr_6653.publishingStatus(param1);
         }
      }
      
      public function competitionStatus(param1:_SafeCls_699) : void
      {
         if(_SafeStr_6653)
         {
            _SafeStr_6653.competitionStatus(param1);
         }
      }
      
      public function sendPhotoData() : Boolean
      {
         var _loc1_:_SafeCls_914 = _SafeStr_7222.getRenderRoomMessage();
         if(_SafeStr_6653)
         {
            _loc1_.addEffectData(_SafeStr_6653.getEffectDataJson());
            _loc1_.setZoom(_SafeStr_6653.getZoom());
         }
         _loc1_.compressData();
         if(_loc1_.isSendable())
         {
            handler.sendPhotoData(_loc1_);
            return true;
         }
         return false;
      }
      
      override public function release() : void
      {
         super.release();
         (_SafeStr_6562 as CameraWidgetHandler).roomDesktop = null;
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
         (_SafeStr_6562 as CameraWidgetHandler).roomDesktop = param1 as RoomDesktop;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_632 = "_-C19"
 * @identifier _SafeCls_699 = "_-P1T"
 * @identifier _SafeCls_914 = "_-l1j"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4726 = "_-sv"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafePkg_474 = "_-A29"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6653 = "_-Hl"
 * @identifier _SafeStr_7222 = "_-5G"
 */
