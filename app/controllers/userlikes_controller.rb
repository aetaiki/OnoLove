class UserlikesController < ApplicationController


    def create
      userlike = current_user.userlikes.create(post_id: params[:post_id])
      redirect_back(fallback_location: root_path)
    end
  
    def destroy
      userlike = Userlike.find_by(post_id: params[:post_id], user_id: current_user.id)
      userlike.destroy
      redirect_back(fallback_location: root_path)
    end

end

def create
  like = current_user.likes.create(tweet_id: params[:tweet_id]) #user_idとtweet_idの二つを代入
  redirect_back(fallback_location: root_path)
end

def destroy
  like = Like.find_by(tweet_id: params[:tweet_id], user_id: current_user.id)
  like.destroy
  redirect_back(fallback_location: root_path)
end
