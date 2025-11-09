package com.sulake.habbo.navigator.lift
{
   import _SafePkg_205._SafeCls_2017;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class LiftDataContainer
   {
      
      private static const DEFAULT_IMAGE:String = "${image.library.url}officialrooms_hq/nav_teaser_wl.png";
      
      private var _navigator:HabboNewNavigator;
      
      private var _liftedRooms:Vector.<_SafeCls_2017> = new Vector.<_SafeCls_2017>(0);
      
      public function LiftDataContainer(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function setLiftedRooms(param1:Vector.<_SafeCls_2017>) : void
      {
         _liftedRooms = param1;
      }
      
      public function get liftedRooms() : Vector.<_SafeCls_2017>
      {
         return _liftedRooms;
      }
      
      public function getUrlForLiftImageAtIndex(param1:int) : String
      {
         if(param1 < 0 || param1 > _liftedRooms.length - 1)
         {
            return "";
         }
         if(_liftedRooms[param1].image == "")
         {
            return "${image.library.url}officialrooms_hq/nav_teaser_wl.png";
         }
         return _navigator.imageLibraryBaseUrl + _liftedRooms[param1].image;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2017 = "_-e1C"
 * @identifier _SafePkg_205 = "_-Rx"
 */
