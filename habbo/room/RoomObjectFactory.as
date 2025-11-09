package com.sulake.habbo.room
{
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.room.object.logic.AvatarLogic;
   import com.sulake.habbo.room.object.logic.PetLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureClothingChangeLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureCreditLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureCuckooClockLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureDiceLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureEcotronBoxLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureExternalImageLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureFireworksLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureGuildCustomizedLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureHabboWheelLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureHockeyScoreLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureJukeboxLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMannequinLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMultiHeightLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMultiStateLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMysteryTrophyLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureNftCreditLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureNftRewardBoxLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureOneWayDoorLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePetProductLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePlaceholderLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePlanetSystemLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePresentLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePushableLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureRandomStateLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureRoomBackgroundLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureRoomBillboardLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureSongDiskLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureSoundMachineLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureStickieLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureTrophyLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureWelcomeGiftLogic;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6109;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_5958;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6140;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6082;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6133;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_5967;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6121;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6077;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6028;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6089;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6128;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_5980;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6071;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_5998;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6084;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_5975;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6009;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6027;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6064;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6055;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6130;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6136;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6085;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6052;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6074;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6054;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6056;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6017;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6015;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6010;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6095;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6037;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6026;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_6106;
   import com.sulake.habbo.room.object.logic.game.SnowballLogic;
   import com.sulake.habbo.room.object.logic.game._SafeCls_6014;
   import com.sulake.habbo.room.object.logic.room.RoomLogic;
   import com.sulake.habbo.room.object.logic.room.RoomTileCursorLogic;
   import com.sulake.habbo.room.object.logic.room.SelectionArrowLogic;
   import com.sulake.room.IRoomObjectFactory;
   import com.sulake.room.IRoomObjectManager;
   import com.sulake.room.RoomObjectManager;
   import com.sulake.room.object.logic.IRoomObjectEventHandler;
   
   public class RoomObjectFactory extends _SafeCls_54 implements IRoomObjectFactory
   {
      
      private var _SafeStr_9203:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_8370:_SafeCls_58 = new _SafeCls_58();
      
      private var _objectEventListeners:Array = [];
      
      public function RoomObjectFactory(param1:_SafeCls_65, param2:uint = 0)
      {
         super(param1,param2);
      }
      
      public function addObjectEventListener(param1:Function) : void
      {
         if(_objectEventListeners.indexOf(param1) < 0)
         {
            _objectEventListeners.push(param1);
            if(param1 != null)
            {
               for each(var _loc2_ in _SafeStr_8370.getKeys())
               {
                  events.addEventListener(null,param1);
               }
            }
         }
      }
      
      public function removeObjectEventListener(param1:Function) : void
      {
         var _loc2_:int = int(_objectEventListeners.indexOf(param1));
         if(_loc2_ >= 0)
         {
            _objectEventListeners.splice(_loc2_,1);
            if(param1 != null)
            {
               for each(var _loc3_ in _SafeStr_8370.getKeys())
               {
                  events.removeEventListener(null,param1);
               }
            }
         }
      }
      
      private function addTrackedEventType(param1:String) : void
      {
         if(_SafeStr_8370.getValue(param1) == null)
         {
            _SafeStr_8370.add(param1,true);
            for each(var _loc2_ in _objectEventListeners)
            {
               if(_loc2_ != null)
               {
                  events.addEventListener(param1,_loc2_);
               }
            }
         }
      }
      
      public function createRoomObjectLogic(param1:String) : IRoomObjectEventHandler
      {
         var _loc6_:IRoomObjectEventHandler = null;
         var _loc3_:Class = null;
         switch(param1)
         {
            case "furniture_basic":
               _loc3_ = _SafeCls_5958;
               break;
            case "furniture_multistate":
               _loc3_ = FurnitureMultiStateLogic;
               break;
            case "furniture_multiheight":
               _loc3_ = FurnitureMultiHeightLogic;
               break;
            case "furniture_placeholder":
               _loc3_ = FurniturePlaceholderLogic;
               break;
            case "user":
            case "bot":
            case "rentable_bot":
               _loc3_ = AvatarLogic;
               break;
            case "pet":
               _loc3_ = PetLogic;
               break;
            case "furniture_randomstate":
               _loc3_ = FurnitureRandomStateLogic;
               break;
            case "furniture_credit":
               _loc3_ = FurnitureCreditLogic;
               break;
            case "furniture_stickie":
               _loc3_ = FurnitureStickieLogic;
               break;
            case "furniture_external_image_wallitem":
               _loc3_ = FurnitureExternalImageLogic;
               break;
            case "furniture_present":
               _loc3_ = FurniturePresentLogic;
               break;
            case "furniture_trophy":
               _loc3_ = FurnitureTrophyLogic;
               break;
            case "furniture_ecotron_box":
               _loc3_ = FurnitureEcotronBoxLogic;
               break;
            case "furniture_dice":
               _loc3_ = FurnitureDiceLogic;
               break;
            case "furniture_hockey_score":
               _loc3_ = FurnitureHockeyScoreLogic;
               break;
            case "furniture_habbowheel":
               _loc3_ = FurnitureHabboWheelLogic;
               break;
            case "furniture_one_way_door":
               _loc3_ = FurnitureOneWayDoorLogic;
               break;
            case "furniture_planet_system":
               _loc3_ = FurniturePlanetSystemLogic;
               break;
            case "furniture_window":
               _loc3_ = _SafeCls_6055;
               break;
            case "furniture_roomdimmer":
               _loc3_ = _SafeCls_5967;
               break;
            case "tile_cursor":
               _loc3_ = RoomTileCursorLogic;
               break;
            case "selection_arrow":
               _loc3_ = SelectionArrowLogic;
               break;
            case "furniture_sound_machine":
               _loc3_ = FurnitureSoundMachineLogic;
               break;
            case "furniture_jukebox":
               _loc3_ = FurnitureJukeboxLogic;
               break;
            case "furniture_crackable":
               _loc3_ = _SafeCls_6017;
               break;
            case "furniture_song_disk":
               _loc3_ = FurnitureSongDiskLogic;
               break;
            case "furniture_pushable":
               _loc3_ = FurniturePushableLogic;
               break;
            case "furniture_clothing_change":
               _loc3_ = FurnitureClothingChangeLogic;
               break;
            case "furniture_counter_clock":
               _loc3_ = _SafeCls_6121;
               break;
            case "furniture_score":
               _loc3_ = _SafeCls_6133;
               break;
            case "furniture_es":
               _loc3_ = _SafeCls_6095;
               break;
            case "furniture_fireworks":
               _loc3_ = FurnitureFireworksLogic;
               break;
            case "furniture_bb":
               _loc3_ = FurnitureRoomBillboardLogic;
               break;
            case "furniture_bg":
               _loc3_ = FurnitureRoomBackgroundLogic;
               break;
            case "furniture_welcome_gift":
               _loc3_ = FurnitureWelcomeGiftLogic;
               break;
            case "furniture_floor_hole":
               _loc3_ = _SafeCls_6106;
               break;
            case "room":
               _loc3_ = RoomLogic;
               break;
            case "furniture_mannequin":
               _loc3_ = FurnitureMannequinLogic;
               break;
            case "furniture_guild_customized":
               _loc3_ = FurnitureGuildCustomizedLogic;
               break;
            case "furniture_group_forum_terminal":
               _loc3_ = _SafeCls_6026;
               break;
            case "furniture_pet_customization":
               _loc3_ = FurniturePetProductLogic;
               break;
            case "game_snowball":
               _loc3_ = SnowballLogic;
               break;
            case "game_snowsplash":
               _loc3_ = _SafeCls_6014;
               break;
            case "furniture_cuckoo_clock":
               _loc3_ = FurnitureCuckooClockLogic;
               break;
            case "furniture_vote_counter":
               _loc3_ = _SafeCls_6109;
               break;
            case "furniture_vote_majority":
               _loc3_ = _SafeCls_6085;
               break;
            case "furniture_soundblock":
               _loc3_ = _SafeCls_6071;
               break;
            case "furniture_random_teleport":
               _loc3_ = _SafeCls_6074;
               break;
            case "furniture_monsterplant_seed":
               _loc3_ = _SafeCls_6056;
               break;
            case "furniture_purchasable_clothing":
               _loc3_ = _SafeCls_5998;
               break;
            case "furniture_background_color":
               _loc3_ = _SafeCls_6077;
               break;
            case "furniture_area_hide":
               _loc3_ = _SafeCls_5980;
               break;
            case "furniture_mysterybox":
               _loc3_ = _SafeCls_6010;
               break;
            case "furniture_effectbox":
               _loc3_ = _SafeCls_6009;
               break;
            case "furniture_mysterytrophy":
               _loc3_ = FurnitureMysteryTrophyLogic;
               break;
            case "furniture_achievement_resolution":
               _loc3_ = _SafeCls_6028;
               break;
            case "furniture_lovelock":
               _loc3_ = _SafeCls_6084;
               break;
            case "furniture_wildwest_wanted":
               _loc3_ = _SafeCls_6037;
               break;
            case "furniture_hween_lovelock":
               _loc3_ = _SafeCls_6140;
               break;
            case "furniture_badge_display":
               _loc3_ = _SafeCls_6027;
               break;
            case "furniture_high_score":
               _loc3_ = _SafeCls_6052;
               break;
            case "furniture_internal_link":
               _loc3_ = _SafeCls_6064;
               break;
            case "furniture_editable_internal_link":
               _loc3_ = _SafeCls_5975;
               break;
            case "furniture_editable_room_link":
               _loc3_ = _SafeCls_6015;
               break;
            case "furniture_custom_stack_height":
               _loc3_ = _SafeCls_6054;
               break;
            case "furniture_youtube":
               _loc3_ = _SafeCls_6136;
               break;
            case "furniture_rentable_space":
               _loc3_ = _SafeCls_6130;
               break;
            case "furniture_change_state_when_step_on":
               _loc3_ = _SafeCls_6128;
               break;
            case "furniture_vimeo":
               _loc3_ = _SafeCls_6082;
               break;
            case "furniture_crafting_gizmo":
               _loc3_ = _SafeCls_6089;
               break;
            case "furniture_nft_credit":
               _loc3_ = FurnitureNftCreditLogic;
               break;
            case "furniture_nft_reward_box":
               _loc3_ = FurnitureNftRewardBoxLogic;
         }
         if(_loc3_ == null)
         {
            return null;
         }
         var _loc4_:Object = new _loc3_();
         if(_loc4_ is IRoomObjectEventHandler)
         {
            _loc6_ = _loc4_ as IRoomObjectEventHandler;
            _loc6_.eventDispatcher = this.events;
            if(_SafeStr_9203.getValue(param1) == null)
            {
               _SafeStr_9203.add(param1,true);
               var _loc2_:Array = _loc6_.getEventTypes();
               for each(var _loc5_ in null)
               {
                  addTrackedEventType(_loc5_);
               }
            }
            return _loc6_;
         }
         return null;
      }
      
      public function createRoomObjectManager() : IRoomObjectManager
      {
         return new RoomObjectManager();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_5958 = "_-52w"
 * @identifier _SafeCls_5967 = "_-E14"
 * @identifier _SafeCls_5975 = "_-T1J"
 * @identifier _SafeCls_5980 = "_-KM"
 * @identifier _SafeCls_5998 = "_-M1"
 * @identifier _SafeCls_6009 = "_-W1"
 * @identifier _SafeCls_6010 = "_-s1k"
 * @identifier _SafeCls_6014 = "_-t1b"
 * @identifier _SafeCls_6015 = "_-s16"
 * @identifier _SafeCls_6017 = "_-rM"
 * @identifier _SafeCls_6026 = "_-z1y"
 * @identifier _SafeCls_6027 = "_-eU"
 * @identifier _SafeCls_6028 = "_-F2c"
 * @identifier _SafeCls_6037 = "_-t7"
 * @identifier _SafeCls_6052 = "_-q1m"
 * @identifier _SafeCls_6054 = "_-qh"
 * @identifier _SafeCls_6055 = "_-mW"
 * @identifier _SafeCls_6056 = "_-ql"
 * @identifier _SafeCls_6064 = "_-j3"
 * @identifier _SafeCls_6071 = "_-L1s"
 * @identifier _SafeCls_6074 = "_-q8"
 * @identifier _SafeCls_6077 = "_-F1Y"
 * @identifier _SafeCls_6082 = "_-8V"
 * @identifier _SafeCls_6084 = "_-O1P"
 * @identifier _SafeCls_6085 = "_-pK"
 * @identifier _SafeCls_6089 = "_-Gp"
 * @identifier _SafeCls_6095 = "_-t1g"
 * @identifier _SafeCls_6106 = "_-zg"
 * @identifier _SafeCls_6109 = "_-42V"
 * @identifier _SafeCls_6121 = "_-E21"
 * @identifier _SafeCls_6128 = "_-KH"
 * @identifier _SafeCls_6130 = "_-nB"
 * @identifier _SafeCls_6133 = "_-C2T"
 * @identifier _SafeCls_6136 = "_-p1s"
 * @identifier _SafeCls_6140 = "_-72i"
 * @identifier _SafeStr_8370 = "_-A2y"
 * @identifier _SafeStr_9203 = "_-i1A"
 */
