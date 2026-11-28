class mx.transitions.Transition
{
   var _content;
   var _easing;
   var _height;
   var _innerBounds;
   var _manager;
   var _outerBounds;
   var _progress;
   var _twn;
   var _width;
   var addEventListener;
   var dispatchEvent;
   var removeEventListener;
   static var version = "1.1.0.52";
   static var IN = 0;
   static var OUT = 1;
   var type = mx.transitions.Transition;
   var className = "Transition";
   var _direction = 0;
   var _duration = 2;
   static var __mixinFED = mx.events.EventDispatcher.initialize(mx.transitions.Transition.prototype);
   function Transition(content, transParams, manager)
   {
      if(!arguments.length)
      {
         return;
      }
      this.init(content,transParams,manager);
   }
   function set manager(mgr)
   {
      if(this._manager != undefined)
      {
         this.removeEventListener("transitionInDone",this._manager);
         this.removeEventListener("transitionOutDone",this._manager);
         this.removeEventListener("transitionProgress",this._manager);
      }
      this._manager = mgr;
      this.addEventListener("transitionInDone",this._manager);
      this.addEventListener("transitionOutDone",this._manager);
      this.addEventListener("transitionProgress",this._manager);
   }
   function get manager()
   {
      return this._manager;
   }
   function set content(c)
   {
      if(typeof c == "movieclip")
      {
         this._content = c;
         this._twn.obj = c;
      }
   }
   function get content()
   {
      return this._content;
   }
   function set direction(direction)
   {
      this._direction = !direction ? 0 : 1;
   }
   function get direction()
   {
      return this._direction;
   }
   function set duration(d)
   {
      if(d)
      {
         this._duration = d;
         this._twn.duration = d;
      }
   }
   function get duration()
   {
      return this._duration;
   }
   function set easing(e)
   {
      if(typeof e == "string")
      {
         e = eval(e);
      }
      else if(e == undefined)
      {
         e = this._noEase;
      }
      this._easing = e;
      this._twn.easing = e;
   }
   function get easing()
   {
      return this._easing;
   }
   function set progress(p)
   {
      if(this._progress == p)
      {
         return;
      }
      this._progress = p;
      if(this._direction)
      {
         this._render(1 - p);
      }
      else
      {
         this._render(p);
      }
      this.dispatchEvent({type:"transitionProgress",target:this,progress:p});
   }
   function get progress()
   {
      return this._progress;
   }
   function init(content, transParams, manager)
   {
      this.content = content;
      this.direction = transParams.direction;
      this.duration = transParams.duration;
      this.easing = transParams.easing;
      this.manager = manager;
      this._innerBounds = this.manager._innerBounds;
      this._outerBounds = this.manager._outerBounds;
      this._width = this.manager._width;
      this._height = this.manager._height;
      this._resetTween();
   }
   function toString()
   {
      return "[Transition " + this.className + "]";
   }
   function start()
   {
      this.content._visible = true;
      this._twn.start();
   }
   function stop()
   {
      this._twn.fforward();
      this._twn.stop();
   }
   function cleanUp()
   {
      this.removeEventListener("transitionInDone",this._manager);
      this.removeEventListener("transitionOutDone",this._manager);
      this.removeEventListener("transitionProgress",this._manager);
      this.stop();
   }
   function getNextHighestDepthMC(mc)
   {
      var _loc4_ = mc.getNextHighestDepth();
      if(_loc4_ != undefined)
      {
         return _loc4_;
      }
      _loc4_ = -1;
      var _loc3_;
      var _loc1_;
      for(var _loc5_ in mc)
      {
         _loc1_ = mc[_loc5_];
         if(typeof _loc1_ == "movieclip" && _loc1_._parent == mc)
         {
            _loc3_ = _loc1_.getDepth();
            if(_loc3_ > _loc4_)
            {
               _loc4_ = _loc3_;
            }
         }
      }
      return _loc4_ + 1;
   }
   function drawBox(mc, x, y, w, h)
   {
      mc.moveTo(x,y);
      mc.lineTo(x + w,y);
      mc.lineTo(x + w,y + h);
      mc.lineTo(x,y + h);
      mc.lineTo(x,y);
   }
   function drawCircle(mc, x, y, r)
   {
      mc.moveTo(x + r,y);
      mc.curveTo(r + x,0.41421356237309503 * r + y,0.7071067811865475 * r + x,0.7071067811865475 * r + y);
      mc.curveTo(0.41421356237309503 * r + x,r + y,x,r + y);
      mc.curveTo(-0.41421356237309503 * r + x,r + y,-0.7071067811865475 * r + x,0.7071067811865475 * r + y);
      mc.curveTo(- r + x,0.41421356237309503 * r + y,- r + x,y);
      mc.curveTo(- r + x,-0.41421356237309503 * r + y,-0.7071067811865475 * r + x,-0.7071067811865475 * r + y);
      mc.curveTo(-0.41421356237309503 * r + x,- r + y,x,- r + y);
      mc.curveTo(0.41421356237309503 * r + x,- r + y,0.7071067811865475 * r + x,-0.7071067811865475 * r + y);
      mc.curveTo(r + x,-0.41421356237309503 * r + y,r + x,y);
   }
   function _render(p)
   {
   }
   function _resetTween()
   {
      this._twn.stop();
      this._twn.removeListener(this);
      this._twn = new mx.transitions.Tween(this,null,this.easing,0,1,this.duration,true);
      this._twn.stop();
      this._twn.prop = "progress";
      this._twn.addListener(this);
   }
   function _noEase(t, b, c, d)
   {
      return c * t / d + b;
   }
   function onMotionFinished(src)
   {
      if(this.direction)
      {
         this.dispatchEvent({type:"transitionOutDone",target:this});
      }
      else
      {
         this.dispatchEvent({type:"transitionInDone",target:this});
      }
   }
}
