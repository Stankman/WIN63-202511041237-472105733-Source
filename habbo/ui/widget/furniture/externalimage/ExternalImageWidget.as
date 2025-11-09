package com.sulake.habbo.ui.widget.furniture.externalimage
{
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_2117.JSONDecoder;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.assets.loaders.BitmapFileLoader;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6022;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_6061;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_4308;
   import com.sulake.habbo.inventory.items._SafeCls_6011;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.ExternalImageWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.utils.AlertDialogCaption;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.room.object.IRoomObject;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   
   public class ExternalImageWidget extends RoomWidgetBase
   {
      
      private static const TYPE_PHOTO_POSTER:String = "photo_poster";
      
      private static const TYPE_SELFIE:String = "selfie";
      
      private static const TYPE_LEGACY:String = "legacy";
      
      private static const HORIZONTAL_ITEM_SPACING:int = 10;
      
      private static const VERTICAL_SPACE:int = 71;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6666:_SafeCls_6139;
      
      private var _moderationText:_SafeCls_6022;
      
      private var _makeOwnButton:_SafeCls_5959;
      
      private var _SafeStr_2287:_SafeCls_5959;
      
      private var _SafeStr_8378:_SafeCls_5986;
      
      private var _bgBorder:_SafeCls_5959;
      
      private var _buttonContainer:_SafeCls_5986;
      
      private var _shareArea:_SafeCls_5986;
      
      private var _shareButton:_SafeCls_5959;
      
      private var _senderNameButton:IRegionWindow;
      
      private var _SafeStr_9073:ILabelWindow;
      
      private var _SafeStr_7607:TextField;
      
      private var _SafeStr_8577:ILabelWindow;
      
      private var _SafeStr_8170:BitmapFileLoader;
      
      private var _SafeStr_8914:Bitmap;
      
      private var _inventory:_SafeCls_4308;
      
      private var _SafeStr_7895:int;
      
      private var _SafeStr_7867:String;
      
      private var _caption:String;
      
      private var _SafeStr_3130:int;
      
      private var _SafeStr_7379:String;
      
      private var _SafeStr_8741:_SafeCls_5986;
      
      private var _SafeStr_7425:String;
      
      private var _SafeStr_10931:_SafeCls_6139;
      
      private var _habboHelp:IHabboHelp;
      
      private var _roomEngine:IRoomEngine;
      
      private var reportWindow:_SafeCls_5986;
      
      private var _SafeStr_6900:int = 0;
      
      private var _SafeStr_8856:Boolean = false;
      
      private var _SafeStr_6578:_SafeCls_54;
      
      public function ExternalImageWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_4308, param6:IHabboHelp, param7:IRoomEngine, param8:_SafeCls_54)
      {
         super(param1,param2,param3,param4);
         _window = param2.buildFromXML(param3.getAssetByName("stories_image_widget_xml").content as XML) as _SafeCls_5986;
         ownHandler.widget = this;
         _SafeStr_2287 = _window.findChildByName("closebutton") as _SafeCls_5959;
         _SafeStr_6666 = _window.findChildByName("imageLoader") as _SafeCls_6139;
         _moderationText = _window.findChildByName("moderationText") as _SafeCls_6022;
         _moderationText.addEventListener("WE_LINK",onClickModerationInfoLink);
         _shareArea = _window.findChildByName("shareArea") as _SafeCls_5986;
         _SafeStr_8378 = _window.findChildByName("removeButtonContainer") as _SafeCls_5986;
         _makeOwnButton = _window.findChildByName("makeOwnButton") as _SafeCls_5959;
         _shareButton = _window.findChildByName("shareButtonContainer") as _SafeCls_5959;
         _bgBorder = _window.findChildByName("bgBorder") as _SafeCls_5959;
         _senderNameButton = _window.findChildByName("senderNameButton") as IRegionWindow;
         _SafeStr_9073 = _window.findChildByName("senderName") as ILabelWindow;
         _SafeStr_7607 = new TextField();
         if(ownHandler.container.roomSession.roomControllerLevel == 5)
         {
            var _loc9_:_SafeCls_6051 = _window.findChildByName("name_copy_wrapper") as _SafeCls_6051;
            _SafeStr_7607.textColor = 10061943;
            _SafeStr_7607.text = "";
            null.setDisplayObject(_SafeStr_7607);
         }
         _SafeStr_8577 = _window.findChildByName("creationDate") as ILabelWindow;
         _buttonContainer = _window.findChildByName("buttonContainer") as _SafeCls_5986;
         _inventory = param5;
         _habboHelp = param6;
         _roomEngine = param7;
         _SafeStr_8741 = _window.findChildByName("reportButtonContainer") as _SafeCls_5986;
         _window.procedure = onWindowEvent;
         _window.center();
         _shareArea.visible = false;
         _SafeStr_6578 = param8;
         hide();
      }
      
      private function get ownHandler() : ExternalImageWidgetHandler
      {
         return _SafeStr_6562 as ExternalImageWidgetHandler;
      }
      
      public function showWithRoomObject(param1:IRoomObject) : void
      {
         _SafeStr_7895 = param1.getId();
         _SafeStr_7425 = param1.getType();
         _SafeStr_8856 = false;
         _SafeStr_8378.visible = ownHandler.hasRightsToRemove();
         if(getType() == "photo_poster")
         {
            _SafeStr_8741.visible = true;
         }
         else
         {
            _SafeStr_8741.visible = ownHandler.isSelfieReportingEnabled();
         }
         show(param1.getModel().getString("furniture_data"));
         var _loc2_:Vector.<IRoomObject> = getWallItemsOfCurrentTypeInRoom();
         if(_loc2_.indexOf(param1) != -1)
         {
            _SafeStr_6900 = _loc2_.indexOf(param1);
         }
      }
      
      public function showWithFurniID(param1:int) : void
      {
         var _loc2_:_SafeCls_6011 = _inventory.getWallItemById(param1);
         if(_loc2_)
         {
            _SafeStr_7895 = param1;
            _SafeStr_7425 = _roomEngine.getWallItemType(_loc2_.type);
            _SafeStr_8856 = true;
            _SafeStr_8378.visible = false;
            _SafeStr_8741.visible = false;
            show(_loc2_.stuffData.getLegacyString());
         }
      }
      
      private function show(param1:String) : void
      {
         if(ownHandler.storiesImageUrlBase == "disabled")
         {
            return;
         }
         clearImage();
         if(param1 != null)
         {
            readFurniJson(param1);
         }
      }
      
      private function showNext() : void
      {
         var _loc1_:Vector.<IRoomObject> = getWallItemsOfCurrentTypeInRoom();
         if(_loc1_.length > 0)
         {
            _SafeStr_6900 = _SafeStr_6900 + 1;
            if(_SafeStr_6900 > _loc1_.length - 1)
            {
               _SafeStr_6900 = 0;
            }
            showWithRoomObject(_loc1_[_SafeStr_6900]);
         }
      }
      
      private function showPrevious() : void
      {
         var _loc1_:Vector.<IRoomObject> = getWallItemsOfCurrentTypeInRoom();
         if(_loc1_.length > 0)
         {
            _SafeStr_6900 = _SafeStr_6900 - 1;
            if(_SafeStr_6900 < 0)
            {
               _SafeStr_6900 = _loc1_.length - 1;
            }
            showWithRoomObject(_loc1_[_SafeStr_6900]);
         }
      }
      
      private function getWallItemsOfCurrentTypeInRoom() : Vector.<IRoomObject>
      {
         var _loc2_:Vector.<IRoomObject> = new Vector.<IRoomObject>();
         var _loc3_:Array = _roomEngine.getObjectsByCategory(20);
         for each(var _loc1_ in _loc3_)
         {
            if(_loc1_.getType() == _SafeStr_7425)
            {
               _loc2_.push(_loc1_);
            }
         }
         return _loc2_;
      }
      
      private function clearImage() : void
      {
         _SafeStr_7867 = null;
         _caption = "";
         var _loc1_:ITextWindow = _window.findChildByName("captionText") as ITextWindow;
         _loc1_.text = "";
         _senderNameButton.visible = false;
         _SafeStr_3130 = 0;
         _SafeStr_9073.caption = "";
         _SafeStr_7607.text = "";
         _SafeStr_8577.caption = "";
         _SafeStr_7379 = null;
         _moderationText.visible = false;
         drawImage(new Bitmap(new BitmapData(_SafeStr_6666.width - 2,_SafeStr_6666.height - 2,false,0)));
      }
      
      private function readFurniJson(param1:String) : void
      {
         try
         {
            _SafeStr_7867 = new JSONDecoder(param1,false).getValue().id;
            if(_SafeStr_7867)
            {
               loadExternalData();
               return;
            }
            loadPhoto(param1,getImageUrl(new JSONDecoder(param1,false).getValue()));
         }
         catch(error:Error)
         {
         }
      }
      
      private function getImageUrl(param1:Object) : String
      {
         var _loc3_:String = null;
         var _loc2_:String = getJsonValue(param1,"w","url");
         if(_loc2_.indexOf("http") != 0)
         {
            _loc3_ = "postcards/selfie/";
            if(getType() == "photo_poster")
            {
               _loc3_ = "";
            }
            if(_loc2_.indexOf(".png") == -1)
            {
               _loc2_ += ".png";
            }
            _loc2_ = ownHandler.storiesImageUrlBase + _loc3_ + _loc2_;
         }
         return _loc2_;
      }
      
      private function loadPhoto(param1:String, param2:String) : void
      {
         var _loc8_:Object = null;
         try
         {
            _loc8_ = new JSONDecoder(param1,false).getValue();
         }
         catch(error:Error)
         {
            return;
         }
         if(!param2)
         {
            param2 = getImageUrl(_loc8_);
         }
         _SafeStr_8170 = new BitmapFileLoader("image/png",new URLRequest(param2));
         _SafeStr_8170.addEventListener("AssetLoaderEventComplete",onImageLoaded);
         var _loc4_:String = getJsonValue(_loc8_,"n","creator_name");
         var _loc5_:String = getJsonValue(_loc8_,"s","creator_id");
         var _loc11_:String = getJsonValue(_loc8_,"u","unique_id");
         var _loc6_:String = getJsonValue(_loc8_,"t","time");
         var _loc9_:Date = new Date(Number(_loc6_));
         if(_loc4_)
         {
            _SafeStr_9073.caption = _loc4_;
            _senderNameButton.visible = true;
            _SafeStr_7607.text = _loc4_;
            _SafeStr_3130 = int(_loc5_);
            _SafeStr_8577.caption = _loc9_.date + "-" + (_loc9_.month + 1) + "-" + _loc9_.fullYear;
         }
         if(ownHandler.storiesImageShareUrl && ownHandler.storiesImageShareUrl.length > 4)
         {
            var _loc3_:_SafeCls_5959 = _window.findChildByName("urlField") as _SafeCls_5959;
            var _loc10_:String = ownHandler.storiesImageShareUrl.replace("%id%",_loc11_);
            null.caption = null;
            _SafeStr_7379 = null;
         }
         _caption = getJsonValue(_loc8_,"m","caption");
         if(_caption)
         {
            var _loc7_:ITextWindow = _window.findChildByName("captionText") as ITextWindow;
            _loc7_.text = _caption;
         }
      }
      
      private function getJsonValue(param1:Object, param2:String, param3:String = null) : String
      {
         var _loc4_:String = null;
         _loc4_ = param1[param2];
         if(!_loc4_ && param3)
         {
            _loc4_ = param1[param3];
         }
         return _loc4_;
      }
      
      private function onImageLoaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:Bitmap = null;
         if(_SafeStr_8170)
         {
            _loc2_ = _SafeStr_8170.content as Bitmap;
            if(_loc2_)
            {
               _SafeStr_6666.width = _loc2_.width + 2;
               _SafeStr_6666.height = _loc2_.height + 2;
               drawImage(_loc2_);
            }
         }
      }
      
      private function drawImage(param1:Bitmap) : void
      {
         _SafeStr_8914 = param1;
         _SafeStr_6666.bitmap = new BitmapData(_SafeStr_6666.width,_SafeStr_6666.height,true,0);
         _window.visible = true;
         var _loc3_:_SafeCls_5959 = _window.findChildByName("previousButton");
         var _loc2_:_SafeCls_5959 = _window.findChildByName("nextButton");
         _loc3_.x = 10;
         _bgBorder.y = _bgBorder.x = 0;
         _SafeStr_6666.x = 10 * 2 + _loc3_.width;
         _SafeStr_6666.y = 71;
         _bgBorder.height = _window.height = _SafeStr_6666.height + 71 * 2;
         _bgBorder.width = _window.width = _SafeStr_6666.width + 10 * 4 + _loc3_.width * 2;
         _senderNameButton.x = _SafeStr_6666.right - _senderNameButton.width - 3;
         _senderNameButton.y = _SafeStr_6666.bottom + 3;
         _SafeStr_8577.x = _SafeStr_6666.x + 3;
         _SafeStr_8577.y = _senderNameButton.y = _SafeStr_6666.bottom;
         _buttonContainer.y = 0;
         _buttonContainer.x = _bgBorder.right - _buttonContainer.width;
         _loc2_.x = _SafeStr_6666.right + 10;
         if(_SafeStr_8856)
         {
            _loc2_.visible = _loc3_.visible = false;
         }
         else
         {
            _loc2_.visible = _loc3_.visible = getWallItemsOfCurrentTypeInRoom().length > 1;
         }
         var _loc4_:Matrix = new Matrix();
         var _loc5_:ColorTransform = new ColorTransform();
         _loc5_.color = 0;
         _loc4_.ty += 1;
         _SafeStr_6666.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.tx += 1;
         _loc4_.ty -= 1;
         _SafeStr_6666.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.ty += 2;
         _SafeStr_6666.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.ty -= 1;
         _loc4_.tx += 1;
         _SafeStr_6666.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.tx -= 1;
         _SafeStr_6666.bitmap.draw(param1,_loc4_);
         _window.activate();
         updateWindowPosition();
      }
      
      private function loadExternalData() : void
      {
         var _loc2_:String = ownHandler.extraDataServiceUrl + _SafeStr_7867;
         var _loc1_:URLLoader = new URLLoader(new URLRequest(_loc2_));
         _loc1_.addEventListener("httpStatus",onExternalDataHttpStatus);
         _loc1_.addEventListener("complete",onExternalDataLoaded);
         _loc1_.addEventListener("ioError",onExternalDataError);
      }
      
      private function onExternalDataHttpStatus(param1:HTTPStatusEvent) : void
      {
         if(param1.status == 403 && ownHandler.hasRightsToRemove())
         {
            _moderationText.visible = true;
         }
      }
      
      private function onExternalDataError(param1:Event) : void
      {
         if(!_moderationText.visible)
         {
            _SafeCls_48.log("Extra data loading failed: " + param1.toString());
         }
      }
      
      private function onExternalDataLoaded(param1:Event) : void
      {
         var _loc2_:String = URLLoader(param1.target).data;
         if(_loc2_.length == 0)
         {
            return;
         }
         loadPhoto(_loc2_,null);
      }
      
      override public function dispose() : void
      {
         if(!_window)
         {
            return;
         }
         _SafeStr_6666 = null;
         _SafeStr_2287 = null;
         _bgBorder = null;
         _makeOwnButton = null;
         _SafeStr_8378 = null;
         _SafeStr_8170 = null;
         _inventory = null;
         _habboHelp = null;
         _roomEngine = null;
         _SafeStr_3130 = 0;
         _senderNameButton = null;
         _SafeStr_7607 = null;
         _buttonContainer = null;
         _shareArea = null;
         _window.procedure = null;
         _window.dispose();
         _SafeStr_6578 = null;
         super.dispose();
         if(reportWindow)
         {
            reportWindow.destroy();
         }
      }
      
      public function hide() : void
      {
         _window.visible = false;
      }
      
      private function updateWindowPosition() : void
      {
         if(!_SafeStr_8914)
         {
            _window.center();
            return;
         }
         var _loc5_:Stage = _SafeStr_6578.context.displayObjectContainer.stage;
         var _loc1_:Number = (_loc5_.stageWidth - 100) / _SafeStr_8914.width;
         var _loc3_:Number = (_loc5_.stageHeight - 200) / _SafeStr_8914.height;
         if(_loc1_ < 1)
         {
            _window.x = 50;
         }
         else
         {
            _window.x = (_loc5_.stageWidth - _window.width) * 0.5;
         }
         if(_loc3_ < 1)
         {
            _window.y = 50;
         }
         else
         {
            _window.y = (_loc5_.stageHeight - _window.height) * 0.5;
         }
         var _loc4_:_SafeCls_5959 = _window.findChildByName("previousButton");
         var _loc2_:_SafeCls_5959 = _window.findChildByName("nextButton");
         var _loc6_:int = int(_SafeStr_6578.context.displayObjectContainer.stage.stageHeight);
         if(_bgBorder.height > _loc6_)
         {
            _loc4_.y = _loc2_.y = _loc6_ / 2 - _loc4_.height / 2;
         }
         else
         {
            _loc4_.y = _loc2_.y = _bgBorder.height / 2 - _loc4_.height / 2;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2 == _window)
         {
            var _loc6_:* = param1.type;
            if("WE_PARENT_RESIZED" === _loc6_)
            {
               updateWindowPosition();
            }
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "closebutton":
               hide();
               break;
            case "removebutton":
               var _loc3_:_SafeCls_6061 = windowManager.confirm(_SafeStr_2157.getLocalization("inventory.remove.external_image_wallitem_header"),_SafeStr_2157.getLocalization("inventory.remove.external_image_wallitem_body"),0,onDeleteConfirm);
               null.setButtonCaption(16,new AlertDialogCaption(_SafeStr_2157.getLocalization("inventory.remove.external_image_wallitem_delete"),"",true));
               break;
            case "makeOwnButton":
               if(getType() == "photo_poster")
               {
                  var _loc4_:HabboToolbarEvent = new HabboToolbarEvent("HTE_ICON_CAMERA");
                  _loc4_.iconName = "imageWidgetMakeOwn";
                  ownHandler.container.toolbar.events.dispatchEvent(null);
                  hide();
                  break;
               }
               if(_SafeStr_6578.getInteger("spaweb",0) == 1)
               {
                  HabboWebTools.openPage("/stories/cards/selfie/edit");
                  break;
               }
               _SafeStr_6578.context.createLinkEvent("games/play/elisa_habbo_stories?ref=btn_selfie_myo");
               break;
            case "shareButton":
               _shareArea.visible = true;
               HabboTracking.getInstance().trackEventLog("Stories","shareopened","stories.share.clicked",_SafeStr_7425);
               break;
            case "twitterShare":
               navigateToURL(new URLRequest("http://www.twitter.com/share?url=" + _SafeStr_7379),"_blank");
               HabboTracking.getInstance().trackEventLog("Stories","twitter","stories.share.clicked",_SafeStr_7425);
               break;
            case "fbShare":
               navigateToURL(new URLRequest("https://www.facebook.com/sharer/sharer.php?u=" + _SafeStr_7379),"_blank");
               HabboTracking.getInstance().trackEventLog("Stories","facebook","stories.share.clicked",_SafeStr_7425);
               break;
            case "senderNameButton":
               ownHandler.sendMessage(new _SafeCls_450(_SafeStr_3130));
               break;
            case "urlField":
               var _loc5_:ITextFieldWindow = _window.findChildByName("urlField") as ITextFieldWindow;
               _loc5_.setSelection(0,null.length);
               HabboTracking.getInstance().trackEventLog("Stories","fieldselected","stories.share.clicked",_SafeStr_7425);
               break;
            case "reportButton":
               openReportImage();
               break;
            case "nextButton":
               showNext();
               break;
            case "previousButton":
               showPrevious();
         }
      }
      
      private function onClickModerationInfoLink(param1:WindowLinkEvent) : void
      {
         if(param1 != null && !StringUtil.isBlank(param1.link))
         {
            navigateToURL(new URLRequest(param1.link),"_blank");
         }
      }
      
      private function openReportImage() : void
      {
         _habboHelp.startPhotoReportingInNewCfhFlow(_SafeStr_3130,_SafeStr_9073.caption,_SafeStr_7867,_SafeStr_7895);
      }
      
      private function getType() : String
      {
         switch(_SafeStr_7425)
         {
            case "external_image_wallitem_poster":
            case "external_image_wallitem_poster_small":
               return "photo_poster";
            case "external_image_wallitem":
               return "selfie";
            default:
               return "legacy";
         }
      }
      
      private function onReportWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               reportWindow.destroy();
               break;
            case "report_confirm":
               var _loc3_:int = 0;
               var _loc9_:_SafeCls_5959 = reportWindow.findChildByName("reporting_reason");
               if(_loc9_ != null)
               {
                  var _loc8_:ISelectableWindow = ISelectorWindow(null).getSelected();
                  if(_loc8_ != null)
                  {
                     _loc3_ = int(null.name);
                  }
               }
               var _loc6_:String = null;
               var _loc4_:_SafeCls_5959 = reportWindow.findChildByName("input_widget");
               if(_loc4_ != null)
               {
                  var _loc7_:IIlluminaInputWidget = (null as _SafeCls_6062).widget as IIlluminaInputWidget;
                  _loc6_ = _loc7_.message;
               }
               if(!_SafeStr_7379)
               {
                  _SafeStr_7379 = "url not available";
               }
               if(getType() == "photo_poster")
               {
                  var _loc5_:Boolean = _habboHelp.reportPhoto(_SafeStr_7867,0,_roomEngine.activeRoomId,_SafeStr_3130,_SafeStr_7895);
                  break;
               }
               _loc5_ = _habboHelp.reportSelfie(_SafeStr_7379,null,_roomEngine.activeRoomId,_SafeStr_3130,_SafeStr_7895);
         }
      }
      
      private function onDeleteConfirm(param1:_SafeCls_6061, param2:_SafeCls_5966) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            ownHandler.deleteCard(_SafeStr_7895);
         }
      }
      
      override public function release() : void
      {
         hide();
         super.release();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4308 = "_-l1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6011 = "_-zr"
 * @identifier _SafeCls_6022 = "_-K2"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6061 = "_-82X"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_2157 = "_-01s"
 * @identifier _SafeStr_2287 = "_-X1y"
 * @identifier _SafeStr_3130 = "_-v6"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6578 = "_-w1v"
 * @identifier _SafeStr_6666 = "_-ne"
 * @identifier _SafeStr_6900 = "_-R1T"
 * @identifier _SafeStr_7379 = "_-T1i"
 * @identifier _SafeStr_7425 = "_-h1V"
 * @identifier _SafeStr_7607 = "_-jG"
 * @identifier _SafeStr_7867 = "_-gi"
 * @identifier _SafeStr_7895 = "_-X1k"
 * @identifier _SafeStr_8170 = "_-92e"
 * @identifier _SafeStr_8378 = "_-I2A"
 * @identifier _SafeStr_8577 = "_-22n"
 * @identifier _SafeStr_8741 = "_-Q1T"
 * @identifier _SafeStr_8856 = "_-O1R"
 * @identifier _SafeStr_8914 = "_-o19"
 * @identifier _SafeStr_9073 = "_-K1Z"
 * @identifier _SafeStr_10931 = "_-3p"
 */
