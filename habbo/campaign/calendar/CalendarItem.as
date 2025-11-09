package com.sulake.habbo.campaign.calendar
{
   import _SafePkg_1336._SafeCls_1960;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CalendarItem
   {
      
      public static const STATE_UNLOCKED:int = 1;
      
      public static const STATE_LOCKED_AVAILABLE:int = 2;
      
      public static const STATE_LOCKED_EXPIRED:int = 3;
      
      public static const STATE_LOCKED_FUTURE:int = 4;
      
      private static const IMAGE_CLOSED:String = "campaign_calendar_day_generic_button";
      
      private static const IMAGE_ACTIVATED:String = "campaign_calendar_day_generic_activated";
      
      private static const IMAGE_OPENED_BG:String = "campaign_calendar_opened";
      
      private static const ICON_LOCKED:String = "campaign_calendar_generic_lock";
      
      private static const PACKAGE_IMAGE_OFFSETS:Vector.<Point> = new <Point>[new Point(-2,-5),new Point(3,-4),new Point(-3,-3)];
      
      public function CalendarItem()
      {
         super();
      }
      
      public static function populateItem(param1:_SafeCls_5986, param2:_SafeCls_1960, param3:int) : _SafeCls_5986
      {
         var _loc6_:_SafeCls_5986 = param1.clone() as _SafeCls_5986;
         var _loc7_:IStaticBitmapWrapperWindow = _loc6_.findChildByName("bitmap_bg") as IStaticBitmapWrapperWindow;
         var _loc8_:IStaticBitmapWrapperWindow = _loc6_.findChildByName("bitmap_opened_bg") as IStaticBitmapWrapperWindow;
         var _loc4_:IStaticBitmapWrapperWindow = _loc6_.findChildByName("bitmap_lock") as IStaticBitmapWrapperWindow;
         var _loc5_:int;
         switch((_loc5_ = resolveDayState(param2,param3)) - 1)
         {
            case 0:
               _loc7_.assetUri = "campaign_calendar_day_generic_activated";
               _loc4_.assetUri = "";
               _loc8_.visible = true;
               break;
            case 1:
               _loc7_.assetUri = "campaign_calendar_day_generic_button";
               _loc4_.assetUri = null;
               _loc8_.visible = false;
               break;
            case 2:
            case 3:
               _loc7_.assetUri = "campaign_calendar_day_generic_button";
               _loc4_.assetUri = "campaign_calendar_generic_lock";
               _loc8_.visible = false;
         }
         return _loc6_;
      }
      
      public static function updateState(param1:_SafeCls_5986, param2:_SafeCls_1960, param3:int, param4:int) : void
      {
         var _loc5_:IStaticBitmapWrapperWindow = param1.findChildByName("bitmap_bg") as IStaticBitmapWrapperWindow;
         if(!_loc5_)
         {
            return;
         }
         if(param3 == param4)
         {
            if(resolveDayState(param2,param3) == 2)
            {
               showWiggleEffect(_loc5_);
            }
         }
      }
      
      public static function updateThumbnail(param1:_SafeCls_5986, param2:Object) : void
      {
         var _loc5_:IStaticBitmapWrapperWindow = param1.findChildByName("bitmap_bg") as IStaticBitmapWrapperWindow;
         var _loc6_:IStaticBitmapWrapperWindow = param1.findChildByName("bitmap_opened_bg") as IStaticBitmapWrapperWindow;
         var _loc3_:IStaticBitmapWrapperWindow = param1.findChildByName("bitmap_icon") as IStaticBitmapWrapperWindow;
         var _loc4_:_SafeCls_6139 = param1.findChildByName("bitmap_icon2") as _SafeCls_6139;
         _loc5_.assetUri = "campaign_calendar_day_generic_activated";
         var _temp_1:* = _loc4_;
         _loc3_.y = -6;
         _temp_1.y = -6;
         _loc6_.visible = true;
         if(param2 is String)
         {
            _loc3_.assetUri = param2 as String;
            _loc4_.bitmap = null;
            showWiggleEffect(_loc3_);
         }
         if(param2 is BitmapData)
         {
            _loc3_.assetUri = "";
            _loc4_.bitmap = param2 as BitmapData;
            showWiggleEffect(_loc3_);
            showWiggleEffect(_loc4_);
         }
      }
      
      public static function showWiggleEffect(param1:_SafeCls_5959) : void
      {
         new CalendarItemWiggle(param1);
      }
      
      public static function resolveDayState(param1:_SafeCls_1960, param2:int) : int
      {
         if(param1.openedDays.indexOf(param2) > -1)
         {
            return 1;
         }
         if(param2 > param1.currentDay !== true)
         {
            if(param1.missedDays.indexOf(param2) > -1 !== true)
            {
               return 2;
            }
            return 3;
         }
         return 4;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1960 = "_-Z1X"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1336 = "_-V1E"
 */
