class mx.transitions.TransitionManager
{
   var _content;
   var _contentAppearance;
   var _height;
   var _innerBounds;
   var _outerBounds;
   var _transitions;
   var _triggerEvent;
   var _width;
   var addEventListener;
   var dispatchEvent;
   var removeEventListener;
   static var version = "1.1.0.52";
   static var IDCount = 0;
   var type = mx.transitions.TransitionManager;
   var className = "TransitionManager";
   var _visualPropList = {_x:null,_y:null,_xscale:null,_yscale:null,_alpha:null,_rotation:null};
   static var __mixinFED = mx.events.EventDispatcher.initialize(mx.transitions.TransitionManager.prototype);
   function TransitionManager(content)
   {
      this.content = content;
      this._transitions = {};
   }
   function set content(c)
   {
      this.removeEventListener("allTransitionsInDone",this._content);
      this.removeEventListener("allTransitionsOutDone",this._content);
      this._content = c;
      this.saveContentAppearance();
      this.addEventListener("allTransitionsInDone",this._content);
      this.addEventListener("allTransitionsOutDone",this._content);
   }
   function get content()
   {
      return this._content;
   }
   function get transitionsList()
   {
      return this._transitions;
   }
   function get numTransitions()
   {
      var _loc2_ = 0;
      for(var _loc3_ in this._transitions)
      {
         _loc2_ = _loc2_ + 1;
      }
      return _loc2_;
   }
   function get numInTransitions()
   {
      var _loc3_ = 0;
      var _loc2_ = this._transitions;
      for(var _loc4_ in _loc2_)
      {
         if(!_loc2_[_loc4_].direction)
         {
            _loc3_ = _loc3_ + 1;
         }
      }
      return _loc3_;
   }
   function get numOutTransitions()
   {
      var _loc3_ = 0;
      var _loc2_ = this._transitions;
      for(var _loc4_ in _loc2_)
      {
         if(_loc2_[_loc4_].direction)
         {
            _loc3_ = _loc3_ + 1;
         }
      }
      return _loc3_;
   }
   function get contentAppearance()
   {
      return this._contentAppearance;
   }
   static function start(content, transParams)
   {
      if(content.__transitionManager == undefined)
      {
         content.__transitionManager = new mx.transitions.TransitionManager(content);
      }
      if(transParams.direction == 1)
      {
         content.__transitionManager._triggerEvent = "hide";
      }
      else
      {
         content.__transitionManager._triggerEvent = "reveal";
      }
      return content.__transitionManager.startTransition(transParams);
   }
   function startTransition(transParams)
   {
      this.removeTransition(this.findTransition(transParams));
      var _loc3_ = transParams.type;
      var _loc2_ = new _loc3_(this._content,transParams,this);
      this.addTransition(_loc2_);
      _loc2_.start();
      return _loc2_;
   }
   function addTransition(trans)
   {
      trans.ID = ++IDCount;
      this._transitions[trans.ID] = trans;
      return trans;
   }
   function removeTransition(trans)
   {
      if(this._transitions[trans.ID] == undefined)
      {
         return false;
      }
      trans.cleanUp();
      return delete this._transitions[trans.ID];
   }
   function findTransition(transParams)
   {
      var _loc2_;
      for(var _loc4_ in this._transitions)
      {
         _loc2_ = this._transitions[_loc4_];
         if(_loc2_.type == transParams.type)
         {
            return _loc2_;
         }
      }
      return undefined;
   }
   function removeAllTransitions()
   {
      for(var _loc2_ in this._transitions)
      {
         this._transitions[_loc2_].cleanUp();
         this.removeTransition(this._transitions[_loc2_]);
      }
   }
   function saveContentAppearance()
   {
      var _loc2_ = this._content;
      var _loc0_;
      var _loc3_;
      if(this._contentAppearance == undefined)
      {
         _loc3_ = this._contentAppearance = {};
         for(var _loc4_ in this._visualPropList)
         {
            _loc3_[_loc4_] = _loc2_[_loc4_];
         }
         _loc3_.colorTransform = new Color(_loc2_).getTransform();
      }
      this._innerBounds = _loc2_.getBounds(targetPath(_loc2_));
      this._outerBounds = _loc2_.getBounds(targetPath(_loc2_._parent));
      this._width = _loc2_._width;
      this._height = _loc2_._height;
   }
   function restoreContentAppearance()
   {
      var _loc2_ = this._content;
      var _loc3_ = this._contentAppearance;
      for(var _loc4_ in this._visualPropList)
      {
         _loc2_[_loc4_] = _loc3_[_loc4_];
      }
      new Color(_loc2_).setTransform(_loc3_.colorTransform);
   }
   function transitionInDone(e)
   {
      this.removeTransition(e.target);
      var _loc2_;
      if(this.numInTransitions == 0)
      {
         _loc2_ = this._content._visible;
         if(this._triggerEvent == "hide" || this._triggerEvent == "hideChild")
         {
            this._content._visible = false;
         }
         if(_loc2_)
         {
            this.dispatchEvent({type:"allTransitionsInDone",target:this});
         }
      }
   }
   function transitionOutDone(e)
   {
      this.removeTransition(e.target);
      var _loc2_;
      if(this.numOutTransitions == 0)
      {
         this.restoreContentAppearance();
         _loc2_ = this._content._visible;
         if(_loc2_ && (this._triggerEvent == "hide" || this._triggerEvent == "hideChild"))
         {
            this._content._visible = false;
         }
         updateAfterEvent();
         if(_loc2_)
         {
            this.dispatchEvent({type:"allTransitionsOutDone",target:this});
         }
      }
   }
   function toString()
   {
      return "[TransitionManager]";
   }
}
