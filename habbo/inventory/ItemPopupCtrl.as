package com.sulake.habbo.inventory
{
   import _SafePkg_2117.JSONDecoder;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.assets.loaders.BitmapFileLoader;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.*;
   import com.sulake.habbo.inventory.trading.TradingModel;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   import com.sulake.habbo.window.widgets._SafeCls_6025;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.Timer;
   
   public class ItemPopupCtrl
   {
      
      public static const _SafeStr_10880:int = 1;
      
      public static const LOCATION_RIGHT:int = 2;
      
      private static const BOUNDS_MARGIN:int = -5;
      
      private static const OPEN_DELAY_MS:int = 250;
      
      private static const CLOSE_DELAY_MS:int = 100;
      
      private static const IMAGE_MAX_WIDTH:int = 180;
      
      private static const IMAGE_MAX_HEIGHT:int = 200;
      
      private var _SafeStr_7050:Timer = new Timer(250,1);
      
      private var _hideDelayTimer:Timer = new Timer(100,1);
      
      private var _assets:_SafeCls_55;
      
      private var _SafeStr_6602:_SafeCls_5986;
      
      private var _parent:_SafeCls_5986;
      
      private var _SafeStr_9375:int = 2;
      
      private var _SafeStr_7743:BitmapData;
      
      private var _SafeStr_7857:BitmapData;
      
      private var _SafeStr_6548:TradingModel;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_8570:Boolean = false;
      
      public function ItemPopupCtrl(param1:_SafeCls_5986, param2:_SafeCls_55, param3:_SafeCls_4295, param4:TradingModel)
      {
         super();
         if(param1 == null || param2 == null)
         {
            throw new Error("Null pointers passed as argument!");
         }
         _SafeStr_6602 = param1;
         _SafeStr_6602.visible = false;
         _assets = param2;
         _windowManager = param3;
         _SafeStr_7050.addEventListener("timer",onDisplayTimer);
         _hideDelayTimer.addEventListener("timer",onHideTimer);
         _SafeStr_6548 = param4;
         var _loc5_:BitmapDataAsset = _assets.getAssetByName("popup_arrow_right_png") as BitmapDataAsset;
         if(_loc5_ != null && _loc5_.content != null)
         {
            _SafeStr_7857 = _loc5_.content as BitmapData;
         }
         _loc5_ = _assets.getAssetByName("popup_arrow_left_png") as BitmapDataAsset;
         if(_loc5_ != null && _loc5_.content != null)
         {
            _SafeStr_7743 = _loc5_.content as BitmapData;
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7050 != null)
         {
            _SafeStr_7050.removeEventListener("timer",onDisplayTimer);
            _SafeStr_7050.stop();
            _SafeStr_7050 = null;
         }
         if(_hideDelayTimer != null)
         {
            _hideDelayTimer.removeEventListener("timer",onHideTimer);
            _hideDelayTimer.stop();
            _hideDelayTimer = null;
         }
         _assets = null;
         _SafeStr_6602 = null;
         _parent = null;
         _SafeStr_7743 = null;
         _SafeStr_7857 = null;
      }
      
      public function updateContent(param1:_SafeCls_5986, param2:String, param3:BitmapData = null, param4:IProductDisplayInfo = null, param5:IStuffData = null, param6:int = 2, param7:Boolean = false) : void
      {
         if(_SafeStr_6602 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(param3 == null)
         {
            param3 = new BitmapData(1,1,true,16777215);
         }
         if(_parent != null)
         {
            _parent.removeChild(_SafeStr_6602);
         }
         _parent = param1;
         _SafeStr_9375 = param6;
         _SafeStr_8570 = false;
         var _loc14_:ITextWindow = ITextWindow(_SafeStr_6602.findChildByName("item_name_text"));
         if(_loc14_)
         {
            _loc14_.text = param2;
         }
         var _loc17_:_SafeCls_6062 = _SafeCls_6062(_SafeStr_6602.findChildByName("nft_image"));
         var _loc15_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_SafeStr_6602.findChildByName("nft_overlay_icon"));
         var _loc10_:_SafeCls_6062 = _SafeCls_6062(_SafeStr_6602.findChildByName("unique_item_overlay_widget"));
         var _loc9_:_SafeCls_6139 = _SafeStr_6602.findChildByName("item_image") as _SafeCls_6139;
         var _loc18_:_SafeCls_6025 = _loc17_.widget as _SafeCls_6025;
         if(param4 != null)
         {
            _loc17_.visible = true;
            _loc15_.visible = true;
            _loc10_.visible = false;
            _loc9_.visible = false;
            _loc18_.productInfo = param4;
            _SafeStr_6602.height = _loc17_.bottom + 28;
            return;
         }
         _loc17_.visible = false;
         _loc18_.clearPreviewer();
         _loc15_.visible = false;
         _loc9_.visible = true;
         if(param7 && _SafeStr_6548)
         {
            _loc10_.visible = false;
            _loc9_.bitmap = new BitmapData(1,1,true,16777215);
            if(param5 != null)
            {
               _SafeStr_8570 = true;
               var _loc16_:String = param5.getJSONValue("id");
               if(!StringUtil.isBlank(null))
               {
                  loadExtraData(null);
               }
               else
               {
                  var _loc13_:String = param5.getJSONValue("w");
                  if(!StringUtil.isBlank(null))
                  {
                     var _loc11_:String = _SafeStr_6548.getInventory().getProperty("stories.image_url_base") + null;
                     loadImage(null);
                  }
               }
            }
            return;
         }
         var _loc8_:BitmapData = new BitmapData(Math.min(180,param3.width),Math.min(200,param3.height),true,16777215);
         _loc8_.copyPixels(param3,new Rectangle(0,0,_loc8_.width,_loc8_.height),new Point(0,0),null,null,true);
         _loc9_.bitmap = _loc8_;
         _loc9_.width = _loc9_.bitmap.width;
         _loc9_.height = _loc9_.bitmap.height;
         _loc9_.x = (_SafeStr_6602.width - _loc9_.width) / 2;
         _SafeStr_6602.height = _loc9_.bottom + 10;
         if(param5 != null && param5.uniqueSerialNumber > 0)
         {
            var _loc12_:ILimitedItemPreviewOverlayWidget = ILimitedItemPreviewOverlayWidget(_loc10_.widget);
            _loc12_.serialNumber = param5.uniqueSerialNumber;
            null.seriesSize = param5.uniqueSeriesSize;
         }
         else
         {
            _loc10_.visible = false;
         }
      }
      
      private function loadExtraData(param1:String) : void
      {
         var _loc3_:String = _SafeStr_6548.getInventory().getProperty("extra_data_service_url") + param1;
         var _loc2_:URLLoader = new URLLoader(new URLRequest(_loc3_));
         _loc2_.addEventListener("complete",onExtraDataLoaded);
      }
      
      private function onExtraDataLoaded(param1:Event) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = URLLoader(param1.target).data;
         if(_SafeStr_8570 && !StringUtil.isBlank(_loc3_))
         {
            try
            {
               _loc2_ = new JSONDecoder(_loc3_,false).getValue();
               loadImage(_loc2_.url);
            }
            catch(error:Error)
            {
            }
         }
      }
      
      private function loadImage(param1:String) : void
      {
         if(!StringUtil.isBlank(param1))
         {
            var _loc2_:BitmapFileLoader = new BitmapFileLoader("image/png",new URLRequest(param1));
            null.addEventListener("AssetLoaderEventComplete",onExtImageLoaded);
         }
      }
      
      private function onExtImageLoaded(param1:AssetLoaderEvent) : void
      {
         if(!_SafeStr_6602 || !_SafeStr_8570)
         {
            return;
         }
         var _loc4_:_SafeCls_6139 = _SafeStr_6602.findChildByName("item_image") as _SafeCls_6139;
         if(!_loc4_ || _assets == null)
         {
            return;
         }
         var _loc6_:DisplayObject = BitmapFileLoader(param1.target).content as DisplayObject;
         var _loc2_:BitmapData = new BitmapData(Math.min(180,_loc6_.width),Math.min(200,_loc6_.height),true,16777215);
         var _loc3_:Number = 180 / _loc6_.width;
         var _loc5_:Matrix = new Matrix();
         _loc5_.scale(_loc3_,_loc3_);
         _loc2_.draw(_loc6_,_loc5_);
         _loc4_.bitmap = _loc2_;
         _loc4_.width = _loc4_.bitmap.width;
         _loc4_.height = _loc4_.bitmap.height;
         _loc4_.x = (_SafeStr_6602.width - _loc4_.width) / 2;
         _SafeStr_6602.height = _loc4_.bottom + 10;
      }
      
      public function show() : void
      {
         _hideDelayTimer.reset();
         _SafeStr_7050.reset();
         if(_parent == null)
         {
            return;
         }
         _SafeStr_6602.visible = true;
         _parent.addChild(_SafeStr_6602);
         refreshArrow(_SafeStr_9375);
         switch(_SafeStr_9375 - 1)
         {
            case 0:
               _SafeStr_6602.x = -1 * _SafeStr_6602.width - -5;
               break;
            case 1:
               _SafeStr_6602.x = _parent.width + -5;
         }
         _SafeStr_6602.y = (_parent.height - _SafeStr_6602.height) / 2;
      }
      
      public function hide() : void
      {
         _SafeStr_6602.visible = false;
         _hideDelayTimer.reset();
         _SafeStr_7050.reset();
         if(_parent != null)
         {
            _parent.removeChild(_SafeStr_6602);
         }
      }
      
      public function showDelayed() : void
      {
         _hideDelayTimer.reset();
         _SafeStr_7050.reset();
         _SafeStr_7050.start();
      }
      
      public function hideDelayed() : void
      {
         _hideDelayTimer.reset();
         _SafeStr_7050.reset();
         _hideDelayTimer.start();
      }
      
      private function refreshArrow(param1:int = 2) : void
      {
         if(_SafeStr_6602 == null || Boolean(_SafeStr_6602.disposed))
         {
            return;
         }
         var _loc2_:_SafeCls_6139 = _SafeCls_6139(_SafeStr_6602.findChildByName("arrow_pointer"));
         if(!_loc2_)
         {
            return;
         }
         switch(param1 - 1)
         {
            case 0:
               _loc2_.bitmap = _SafeStr_7857.clone();
               _loc2_.width = _SafeStr_7857.width;
               _loc2_.height = _SafeStr_7857.height;
               _loc2_.y = (_SafeStr_6602.height - _SafeStr_7857.height) / 2;
               _loc2_.x = _SafeStr_6602.width - 1;
               break;
            case 1:
               _loc2_.bitmap = _SafeStr_7743.clone();
               _loc2_.width = _SafeStr_7743.width;
               _loc2_.height = _SafeStr_7743.height;
               _loc2_.y = (_SafeStr_6602.height - _SafeStr_7743.height) / 2;
               _loc2_.x = -1 * _SafeStr_7743.width + 1;
         }
         _loc2_.invalidate();
      }
      
      private function onDisplayTimer(param1:TimerEvent) : void
      {
         show();
      }
      
      private function onHideTimer(param1:TimerEvent) : void
      {
         hide();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_6548 = "_-u1G"
 * @identifier _SafeStr_6602 = "_-U1Z"
 * @identifier _SafeStr_7050 = "_-N2F"
 * @identifier _SafeStr_7743 = "_-5M"
 * @identifier _SafeStr_7857 = "_-Jz"
 * @identifier _SafeStr_8570 = "_-Z1h"
 * @identifier _SafeStr_9375 = "_-42Q"
 * @identifier _SafeStr_10880 = "_-I2d"
 */
