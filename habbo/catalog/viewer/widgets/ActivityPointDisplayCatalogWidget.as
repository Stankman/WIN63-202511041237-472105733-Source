package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.purse.PurseUpdateEvent;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   
   public class ActivityPointDisplayCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      public function ActivityPointDisplayCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         var _loc1_:HabboCatalog = HabboCatalog(page.viewer.catalog);
         _loc1_.events.removeEventListener("catalog_purse_update",onPurseUpdate);
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("activityPointDisplayWidget");
         _window.findChildByName("activity_points_txt").caption = "";
         var _loc1_:HabboCatalog = HabboCatalog(page.viewer.catalog);
         _loc1_.events.addEventListener("catalog_purse_update",onPurseUpdate);
         return updateAmount();
      }
      
      private function updateAmount() : Boolean
      {
         if(disposed)
         {
            return false;
         }
         if(_window == null)
         {
            return false;
         }
         var _loc3_:int = getActivityPointType();
         if(_loc3_ < 1 || !_SafeCls_6093.isVisible(_loc3_))
         {
            _window.visible = false;
            return false;
         }
         var _loc1_:HabboCatalog = HabboCatalog(page.viewer.catalog);
         _loc1_.localization.registerParameter("catalog.purchase.youractivitypoints","activitypoints","" + _loc1_.getPurse().getActivityPointsForType(_loc3_));
         _loc1_.localization.registerParameter("catalog.purchase.youractivitypoints","currencyname",_loc1_.getActivityPointName(_loc3_));
         _window.findChildByName("activity_points_txt").caption = _loc1_.localization.getLocalization("catalog.purchase.youractivitypoints");
         var _loc4_:_SafeCls_5959 = _window.findChildByName("activity_point_icon");
         _loc4_.style = _SafeCls_6093.getIconStyleFor(_loc3_,_loc1_,true);
         _window.visible = true;
         return true;
      }
      
      private function onPurseUpdate(param1:PurseUpdateEvent) : void
      {
         updateAmount();
      }
      
      private function getActivityPointType() : int
      {
         if(page == null || page.offers == null)
         {
            return 0;
         }
         for each(var _loc1_ in page.offers)
         {
            if(_loc1_.activityPointType > 0)
            {
               return _loc1_.activityPointType;
            }
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6184 = "_-HU"
 */
