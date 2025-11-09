package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_190._SafeCls_268;
   import _SafePkg_525._SafeCls_957;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_4770;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   
   public class SongDiskProductViewCatalogWidget extends ProductViewCatalogWidget
   {
      
      private var _soundManager:_SafeCls_4770;
      
      private var _SafeStr_2139:IConnection;
      
      private var _playPreviewContainer:_SafeCls_5986;
      
      private var _SafeStr_7370:_SafeCls_5973;
      
      private var _SafeStr_8535:_SafeCls_5959;
      
      private var _SafeStr_7270:int = -1;
      
      private var _officialSongId:String = "";
      
      private var _SafeStr_10583:String = "";
      
      private var _officialSongIdListener:IMessageEvent = null;
      
      public function SongDiskProductViewCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1,param2);
         _SafeStr_7370 = _window.findChildByName("listen") as _SafeCls_5973;
         _SafeStr_8535 = _window.findChildByName("ctlg_song_length");
         if(_SafeStr_7370 != null)
         {
            _SafeStr_7370.addEventListener("WME_CLICK",onClickPlay);
            _SafeStr_7370.disable();
         }
         _playPreviewContainer = _window.findChildByName("playPreviewContainer") as _SafeCls_5986;
         if(_playPreviewContainer != null)
         {
            _playPreviewContainer.visible = false;
         }
         _soundManager = param2.soundManager;
         if(_soundManager != null)
         {
            _soundManager.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
         }
         _SafeStr_2139 = param2.connection;
         if(_SafeStr_2139 && !_officialSongIdListener)
         {
            _officialSongIdListener = new _SafeCls_957(onOfficialSongIdMessageEvent);
            _SafeStr_2139.addMessageEvent(_officialSongIdListener);
         }
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7370 != null)
         {
            _SafeStr_7370.removeEventListener("WME_CLICK",onClickPlay);
         }
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
            if(_soundManager.events != null)
            {
               _soundManager.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
            }
            _soundManager = null;
            if(_SafeStr_2139 && _officialSongIdListener)
            {
               _SafeStr_2139.removeMessageEvent(_officialSongIdListener);
               _officialSongIdListener = null;
            }
            _SafeStr_2139 = null;
         }
         super.dispose();
      }
      
      override public function closed() : void
      {
         super.closed();
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(page.offers.length == 0)
         {
            return false;
         }
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         return true;
      }
      
      private function onClickPlay(param1:WindowMouseEvent) : void
      {
         if(_soundManager != null && _soundManager.musicController != null)
         {
            forceNoFadeoutOnPlayingSong(0);
            forceNoFadeoutOnPlayingSong(3);
            _soundManager.musicController.playSong(_SafeStr_7270,3,15,40,0.5,2);
         }
      }
      
      private function forceNoFadeoutOnPlayingSong(param1:int) : void
      {
         var _loc3_:int = _soundManager.musicController.getSongIdPlayingAtPriority(param1);
         if(_loc3_ != -1)
         {
            var _loc2_:ISongInfo = _soundManager.musicController.getSongInfo(_loc3_);
            if(null.soundObject != null)
            {
               null.soundObject.fadeOutSeconds = 0;
            }
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null || param1.offer == null)
         {
            return;
         }
         var _loc2_:_SafeCls_6006 = param1.offer.product;
         if(_loc2_.extraParam.length > 0)
         {
            _SafeStr_7270 = parseInt(_loc2_.extraParam);
            if(_SafeStr_7270 == 0)
            {
               _officialSongId = _loc2_.extraParam;
               if(_SafeStr_2139)
               {
                  _SafeStr_2139.send(new _SafeCls_268(_officialSongId));
               }
            }
            if(_playPreviewContainer != null)
            {
               _playPreviewContainer.visible = true;
            }
         }
         else
         {
            _SafeStr_7270 = -1;
         }
         updateView();
      }
      
      private function updateView() : void
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:String = null;
         var _loc6_:String = null;
         var _loc3_:_SafeCls_52 = null;
         var _loc7_:String = null;
         var _loc2_:Boolean = false;
         var _loc5_:int = getSongLength();
         if(_loc5_ >= 0)
         {
            _loc1_ = _loc5_ / 60;
            _loc4_ = _loc5_ % 60;
            _loc8_ = "" + _loc1_;
            _loc6_ = "" + _loc4_;
            if(_loc4_ < 10)
            {
               _loc6_ = "0" + _loc6_;
            }
            _loc3_ = (page.viewer.catalog as HabboCatalog).localization;
            _loc3_.registerParameter("catalog.song.length","min",_loc8_);
            _loc7_ = _loc3_.registerParameter("catalog.song.length","sec",_loc6_);
            _loc2_ = true;
            if(_SafeStr_8535 != null)
            {
               _SafeStr_8535.caption = _loc7_;
            }
         }
         else if(_SafeStr_8535 != null)
         {
            _SafeStr_8535.caption = "";
         }
         if(_SafeStr_7370 != null)
         {
            if(_loc2_)
            {
               _SafeStr_7370.enable();
            }
            else
            {
               _SafeStr_7370.disable();
            }
         }
      }
      
      private function getSongLength() : int
      {
         var _loc1_:ISongInfo = null;
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _loc1_ = _soundManager.musicController.getSongInfo(_SafeStr_7270);
            if(_loc1_ != null)
            {
               return _loc1_.length / 1000;
            }
            _soundManager.musicController.requestSongInfoWithoutSamples(_SafeStr_7270);
         }
         return -1;
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         if(param1.id == _SafeStr_7270)
         {
            updateView();
         }
      }
      
      private function onOfficialSongIdMessageEvent(param1:_SafeCls_957) : void
      {
         if(param1.getParser().officialSongId == _officialSongId)
         {
            _SafeStr_7270 = param1.getParser().songId;
            updateView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_268 = "_-A15"
 * @identifier _SafeCls_957 = "_-UH"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafePkg_190 = "_-G2x"
 * @identifier _SafePkg_525 = "_-J1Z"
 * @identifier _SafeStr_2139 = "_-2R"
 * @identifier _SafeStr_7270 = "_-S1U"
 * @identifier _SafeStr_7370 = "_-z8"
 * @identifier _SafeStr_8535 = "_-I1f"
 * @identifier _SafeStr_10583 = "_-Rz"
 */
