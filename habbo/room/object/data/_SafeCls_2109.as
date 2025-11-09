package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_2109 extends _SafeCls_2043 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 6;
      
      private var _SafeStr_2288:String = "";
      
      private var _SafeStr_2481:int = -1;
      
      private var _SafeStr_2377:int = -1;
      
      private var _SafeStr_2203:Vector.<HighScoreData>;
      
      public function _SafeCls_2109()
      {
         super();
      }
      
      public function get scoreType() : int
      {
         return _SafeStr_2481;
      }
      
      public function get clearType() : int
      {
         return _SafeStr_2377;
      }
      
      public function get entries() : Vector.<HighScoreData>
      {
         return _SafeStr_2203;
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2203 = new Vector.<HighScoreData>();
         _SafeStr_2288 = param1.readString();
         _SafeStr_2481 = param1.readInteger();
         _SafeStr_2377 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         var _loc5_:int = 0;
         while(0 < _loc3_)
         {
            var _loc2_:HighScoreData = new HighScoreData();
            null.score = param1.readInteger();
            var _loc4_:int = param1.readInteger();
            var _loc6_:int = 0;
            _SafeStr_2203.push(null);
            _loc5_++;
         }
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         _SafeStr_2203 = new Vector.<HighScoreData>();
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_2481 = param1.getNumber("furniture_highscore_score_type");
         _SafeStr_2377 = param1.getNumber("furniture_highscore_clear_type");
         var _loc3_:int = param1.getNumber("furniture_highscore_data_entry_count");
         var _loc4_:int = 0;
         while(0 < _loc3_)
         {
            var _loc2_:HighScoreData = new HighScoreData();
            null.score = param1.getNumber("furniture_highscore_data_entry_base_score_" + 0);
            null.users = param1.getStringArray("furniture_highscore_data_entry_base_users_" + 0);
            _SafeStr_2203.push(null);
            _loc4_++;
         }
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         var _loc3_:int = 0;
         var _loc2_:HighScoreData = null;
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",6);
         param1.setNumber("furniture_highscore_score_type",_SafeStr_2481);
         param1.setNumber("furniture_highscore_clear_type",_SafeStr_2377);
         if(_SafeStr_2203)
         {
            param1.setNumber("furniture_highscore_data_entry_count",_SafeStr_2203.length);
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_2203.length)
            {
               _loc2_ = _SafeStr_2203[_loc3_];
               param1.setNumber("furniture_highscore_data_entry_base_score_" + _loc3_,_loc2_.score);
               param1.setStringArray("furniture_highscore_data_entry_base_users_" + _loc3_,_loc2_.users);
               _loc3_++;
            }
         }
      }
      
      override public function getLegacyString() : String
      {
         return _SafeStr_2288;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2043 = "_-72W"
 * @identifier _SafeCls_2109 = "_-kd"
 * @identifier _SafeStr_2203 = "_-Rm"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2377 = "_-NK"
 * @identifier _SafeStr_2481 = "_-lr"
 */
