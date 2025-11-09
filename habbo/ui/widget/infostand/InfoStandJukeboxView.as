package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSongUpdateEvent;
   import flash.display.BitmapData;
   
   public class InfoStandJukeboxView extends InfoStandFurniView
   {
      
      private var _SafeStr_2600:int = -1;
      
      private var _songName:String = "";
      
      private var _SafeStr_9472:String = "";
      
      public function InfoStandJukeboxView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override protected function createWindow(param1:String) : void
      {
         var _loc4_:XmlAsset = _SafeStr_6541.assets.getAssetByName("jukebox_view") as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_6553 = _window.getListItemByName("info_border") as _SafeCls_6057;
         _SafeStr_6556 = _window.getListItemByName("button_list") as IItemListWindow;
         if(_SafeStr_6553 != null)
         {
            _SafeStr_6615 = _SafeStr_6553.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_6541.mainContainer.addChild(_window);
         var _loc3_:_SafeCls_5959 = _SafeStr_6553.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         if(_SafeStr_6556 != null)
         {
            var _loc7_:int = 0;
            while(0 < _SafeStr_6556.numListItems)
            {
               var _loc2_:_SafeCls_5959 = _SafeStr_6556.getListItemAt(0);
               null.addEventListener("WME_CLICK",onButtonClicked);
               _loc7_++;
            }
         }
         _SafeStr_6789 = _SafeStr_6553.findChildByTag("catalog");
         if(_SafeStr_6789 != null)
         {
            _SafeStr_6789.addEventListener("WME_CLICK",onCatalogButtonClicked);
         }
         _SafeStr_6804 = _SafeStr_6553.findChildByName("rent_button");
         if(_SafeStr_6804 != null)
         {
            _SafeStr_6804.addEventListener("WME_CLICK",onRentButtonClicked);
         }
         _SafeStr_6811 = _SafeStr_6553.findChildByName("extend_button");
         if(_SafeStr_6811 != null)
         {
            _SafeStr_6811.addEventListener("WME_CLICK",onExtendButtonClicked);
         }
         _SafeStr_6791 = _SafeStr_6553.findChildByName("buyout_button");
         if(_SafeStr_6791 != null)
         {
            _SafeStr_6791.addEventListener("WME_CLICK",onBuyoutButtonClicked);
         }
         var _loc6_:_SafeCls_6139 = _SafeStr_6553.findChildByName("icon_disc") as _SafeCls_6139;
         if(_loc6_ != null)
         {
            var _loc10_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName("jb_icon_disc") as BitmapDataAsset;
            var _loc5_:BitmapData = _loc10_.content as BitmapData;
            _loc6_.bitmap = null.clone();
         }
         var _loc9_:_SafeCls_6139 = _SafeStr_6553.findChildByName("icon_composer") as _SafeCls_6139;
         if(_loc9_ != null)
         {
            _loc10_ = _SafeStr_6541.assets.getAssetByName("jb_icon_composer") as BitmapDataAsset;
            _loc5_ = _loc10_.content as BitmapData;
            _loc9_.bitmap = null.clone();
         }
         var _loc8_:IRegionWindow = _SafeStr_6615.getListItemByName("owner_region") as IRegionWindow;
         if(_loc8_ != null)
         {
            _loc8_.addEventListener("WME_CLICK",onOwnerRegion);
            _loc8_.addEventListener("WME_OVER",onOwnerRegion);
            _loc8_.addEventListener("WME_OUT",onOwnerRegion);
         }
      }
      
      private function set nowPlayingTrackName(param1:String) : void
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_6615.getListItemByName("trackname_container") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _loc2_.getChildByName("track_name_text") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = param1;
         _loc3_.visible = true;
         _loc3_.height = _loc3_.textHeight + 5;
      }
      
      private function set nowPlayingAuthorName(param1:String) : void
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_6615.getListItemByName("creatorname_container") as _SafeCls_5986;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:ITextWindow = _loc2_.getChildByName("track_creator_text") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = param1;
         _loc3_.visible = true;
         _loc3_.height = _loc3_.textHeight + 5;
      }
      
      public function updateSongInfo(param1:RoomWidgetSongUpdateEvent) : void
      {
         if(param1.type == "RWSUE_PLAYING_CHANGED")
         {
            _SafeStr_2600 = param1.songId;
         }
         if(param1.songId == _SafeStr_2600)
         {
            _songName = param1.songName;
            _SafeStr_9472 = param1.songAuthor;
            updateNowPlaying(_SafeStr_2600 >= 0);
         }
      }
      
      private function updateNowPlaying(param1:Boolean) : void
      {
         var _loc2_:String = null;
         var _loc3_:ITextWindow = _SafeStr_6615.getListItemByName("now_playing_text") as ITextWindow;
         if(_loc3_ != null)
         {
            if(param1)
            {
               _loc2_ = _SafeStr_6541.localizations.getLocalization("infostand.jukebox.text.now.playing");
            }
            else
            {
               _loc2_ = _SafeStr_6541.localizations.getLocalization("infostand.jukebox.text.not.playing");
            }
            _loc3_.text = _loc2_;
         }
         if(param1)
         {
            nowPlayingTrackName = _songName;
            nowPlayingAuthorName = _SafeStr_9472;
         }
         else
         {
            nowPlayingTrackName = "";
            nowPlayingAuthorName = "";
         }
         updateWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2600 = "_-52B"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6553 = "_-F2d"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6615 = "_-bj"
 * @identifier _SafeStr_6789 = "_-Y1z"
 * @identifier _SafeStr_6791 = "_-WI"
 * @identifier _SafeStr_6804 = "_-T17"
 * @identifier _SafeStr_6811 = "_-g1y"
 * @identifier _SafeStr_9472 = "_-m9"
 */
