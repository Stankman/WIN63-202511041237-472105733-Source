package com.sulake.habbo.toolbar.extensions
{
   import _SafePkg_215._SafeCls_1132;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class ClubDiscountPromoExtension
   {
      
      private static const _SafeStr_10264:String = "club_promo";
      
      private static const ICON_STYLE_VIP:int = 14;
      
      private static const LINK_COLOR_NORMAL:uint = 16777215;
      
      private static const LINK_COLOR_HIGHLIGHT:uint = 12247545;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6631:_SafeCls_6139;
      
      private var _SafeStr_7297:Timer;
      
      private var _SafeStr_8554:int = 0;
      
      private var _animBlockMoveAmount:int;
      
      private var _SafeStr_7543:Timer;
      
      private var _SafeStr_8002:BitmapData;
      
      private var _SafeStr_7396:Timer;
      
      public function ClubDiscountPromoExtension(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
      }
      
      private function createWindow() : _SafeCls_5986
      {
         var _loc3_:XmlAsset = _toolbar.assets.getAssetByName("club_discount_promotion_xml") as XmlAsset;
         if(_loc3_)
         {
            var _loc1_:_SafeCls_5986 = _toolbar.windowManager.buildFromXML(_loc3_.content as XML,1) as _SafeCls_5986;
         }
         return null;
      }
      
      private function destroyWindow() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
            _SafeStr_6631 = null;
         }
         animate(false);
         destroyExpirationTimer();
      }
      
      public function dispose() : void
      {
         if(_disposed || !_toolbar)
         {
            return;
         }
         if(_toolbar.extensionView)
         {
            _toolbar.extensionView.detachExtension("club_promo");
         }
         clearAnimation();
         destroyWindow();
         _toolbar = null;
         _disposed = true;
      }
      
      private function onTextRegionClicked(param1:WindowMouseEvent) : void
      {
         if(_toolbar.inventory.clubLevel == 2)
         {
            _toolbar.connection.send(new _SafeCls_1158("DiscountPromo","discount","client.club.extend.discount.clicked"));
            _toolbar.connection.send(new _SafeCls_1132());
         }
      }
      
      private function assignState() : void
      {
         switch(_toolbar.inventory.clubLevel)
         {
            case 0:
               setText("${discount.bar.no.club.promo}");
               setClubIcon(14);
               break;
            case 2:
               setText("${discount.bar.vip.expiring}");
               setClubIcon(14);
         }
         animate(true);
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_toolbar.inventory.clubIsExpiring && !_SafeStr_6543 && isExtensionEnabled())
         {
            _SafeStr_6543 = createWindow();
            if(_SafeStr_7396 != null)
            {
               destroyExpirationTimer();
            }
            if(_toolbar.inventory.clubMinutesUntilExpiration < 1440 && _toolbar.inventory.clubMinutesUntilExpiration > 0)
            {
               _SafeStr_7396 = new Timer(_toolbar.inventory.clubMinutesUntilExpiration * 60 * 1000,1);
               _SafeStr_7396.addEventListener("timerComplete",onExtendOfferExpire);
               _SafeStr_7396.start();
            }
            assignState();
            _toolbar.extensionView.attachExtension("club_promo",_SafeStr_6543,10);
         }
         else
         {
            _toolbar.extensionView.detachExtension("club_promo");
            destroyWindow();
         }
      }
      
      private function destroyExpirationTimer() : void
      {
         if(_SafeStr_7396)
         {
            _SafeStr_7396.stop();
            _SafeStr_7396.removeEventListener("timerComplete",onExtendOfferExpire);
            _SafeStr_7396 = null;
         }
      }
      
      private function onExtendOfferExpire(param1:TimerEvent) : void
      {
         _toolbar.extensionView.detachExtension("club_promo");
         destroyWindow();
      }
      
      private function isExtensionEnabled() : Boolean
      {
         if(_toolbar.inventory.clubLevel == 2 && _toolbar.getBoolean("club.membership.extend.vip.promotion.enabled"))
         {
            return true;
         }
         return false;
      }
      
      private function setText(param1:String) : void
      {
         var _loc2_:ITextWindow = null;
         var _loc3_:ITextWindow = null;
         if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.findChildByName("promo_text") as ITextWindow;
            _loc3_ = _SafeStr_6543.findChildByName("promo_text_shadow") as ITextWindow;
            if(_loc2_)
            {
               _loc2_.text = param1;
            }
            if(_loc3_)
            {
               _loc3_.text = param1;
            }
         }
      }
      
      private function animate(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeCls_48.log("Animate window");
            if(_SafeStr_7543)
            {
               _SafeStr_7543.stop();
            }
            _SafeStr_7543 = new Timer(15000);
            _SafeStr_7543.addEventListener("timer",onTriggerTimer);
            _SafeStr_7543.start();
         }
         else
         {
            if(_SafeStr_7543)
            {
               _SafeStr_7543.stop();
               _SafeStr_7543 = null;
            }
            clearAnimation();
         }
      }
      
      private function clearAnimation() : void
      {
         if(_SafeStr_6631)
         {
            _SafeStr_6631.visible = false;
            _SafeStr_6631.bitmap = null;
            _SafeStr_6631 = null;
            _SafeStr_6543.invalidate();
            if(_SafeStr_7297)
            {
               _SafeStr_7297.stop();
               _SafeStr_7297 = null;
            }
         }
      }
      
      private function onTriggerTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_6631)
         {
            if(_SafeStr_6631.context)
            {
               _SafeStr_6631.visible = true;
               resetAnimationVariables();
               startAnimationTimer();
            }
         }
      }
      
      private function resetAnimationVariables() : void
      {
         _SafeStr_6631.x = 3;
         _SafeStr_6631.y = 3;
         _SafeStr_6631.bitmap = _SafeStr_8002.clone();
         _SafeStr_6631.height = _SafeStr_6543.height - 6;
         _SafeStr_6631.width = _SafeStr_6631.bitmap.width;
         _SafeStr_6631.invalidate();
         _animBlockMoveAmount = _SafeStr_6543.width - 7 - _SafeStr_6631.bitmap.width;
         _SafeStr_8554 = 0;
      }
      
      private function startAnimationTimer() : void
      {
         _SafeStr_7297 = new Timer(25,26);
         _SafeStr_7297.addEventListener("timer",onAnimationTimer);
         _SafeStr_7297.addEventListener("timerComplete",onAnimationTimerComplete);
         _SafeStr_7297.start();
      }
      
      private function onAnimationTimer(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:BitmapData = null;
         if(_SafeStr_6631)
         {
            _SafeStr_6631.x = 3 + _SafeStr_8554 / 20 * _animBlockMoveAmount;
            if(_SafeStr_6631.x > _animBlockMoveAmount)
            {
               _loc2_ = _SafeStr_6543.width - 4 - _SafeStr_6631.x;
               _loc3_ = new BitmapData(_loc2_,_SafeStr_8002.height);
               _loc3_.copyPixels(_SafeStr_8002,new Rectangle(0,0,_loc2_,_SafeStr_8002.height),new Point(0,0));
               _SafeStr_6631.bitmap = _loc3_;
               _SafeStr_6631.width = _loc2_;
            }
            _SafeStr_6631.invalidate();
            _SafeStr_8554 = _SafeStr_8554 + 1;
         }
      }
      
      private function onAnimationTimerComplete(param1:TimerEvent) : void
      {
         clearAnimation();
      }
      
      private function setClubIcon(param1:int) : void
      {
         var _loc2_:IIconWindow = null;
         if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.findChildByName("club_icon") as IIconWindow;
            if(_loc2_)
            {
               _loc2_.style = param1;
               _loc2_.invalidate();
            }
         }
      }
      
      private function onTextRegionMouseOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = null;
         if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.findChildByName("promo_text") as ITextWindow;
            _loc2_.textColor = 12247545;
         }
      }
      
      private function onTextRegionMouseOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = null;
         if(_SafeStr_6543)
         {
            _loc2_ = _SafeStr_6543.findChildByName("promo_text") as ITextWindow;
            _loc2_.textColor = 16777215;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_1132 = "_-9x"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_215 = "_-2u"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6631 = "_-kQ"
 * @identifier _SafeStr_7297 = "_-4s"
 * @identifier _SafeStr_7396 = "_-s1n"
 * @identifier _SafeStr_7543 = "_-1x"
 * @identifier _SafeStr_8002 = "_-D2D"
 * @identifier _SafeStr_8554 = "_-02U"
 * @identifier _SafeStr_10264 = "_-12G"
 */
