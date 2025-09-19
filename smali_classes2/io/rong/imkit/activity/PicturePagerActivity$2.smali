.class Lio/rong/imkit/activity/PicturePagerActivity$2;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "PicturePagerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/PicturePagerActivity;->getConversationImageUris(ILio/rong/imlib/RongCommonDefine$GetMessageDirection;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Message;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/PicturePagerActivity;

.field final synthetic val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/PicturePagerActivity;Lio/rong/imlib/RongCommonDefine$GetMessageDirection;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    iput-object p2, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 113
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/PicturePagerActivity$2;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 119
    iget-object v2, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    sget-object v3, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-virtual {v2, v3}, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 120
    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    :cond_0
    const/4 v2, 0x0

    .line 121
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 122
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imlib/model/Message;

    .line 123
    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/ImageMessage;

    if-eqz v4, :cond_2

    .line 124
    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    check-cast v4, Lio/rong/message/ImageMessage;

    .line 125
    invoke-virtual {v4}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Lio/rong/message/ImageMessage;->getRemoteUri()Landroid/net/Uri;

    move-result-object v5

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v5

    .line 127
    :goto_1
    invoke-virtual {v4}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object v6

    if-eqz v6, :cond_2

    if-eqz v5, :cond_2

    .line 128
    new-instance v6, Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;

    iget-object v7, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-virtual {v3}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v3

    invoke-virtual {v4}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v6, v7, v3, v4, v5}, Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;-><init>(Lio/rong/imkit/activity/PicturePagerActivity;ILandroid/net/Uri;Landroid/net/Uri;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 133
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    sget-object v2, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-virtual {p1, v2}, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$600(Lio/rong/imkit/activity/PicturePagerActivity;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 134
    new-instance p1, Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;

    iget-object v2, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {v2}, Lio/rong/imkit/activity/PicturePagerActivity;->access$700(Lio/rong/imkit/activity/PicturePagerActivity;)I

    move-result v3

    iget-object v4, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {v4}, Lio/rong/imkit/activity/PicturePagerActivity;->access$800(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/message/ImageMessage;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/message/ImageMessage;->getThumUri()Landroid/net/Uri;

    move-result-object v4

    iget-object v5, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    .line 135
    invoke-static {v5}, Lio/rong/imkit/activity/PicturePagerActivity;->access$800(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/message/ImageMessage;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v5

    if-nez v5, :cond_4

    iget-object v5, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {v5}, Lio/rong/imkit/activity/PicturePagerActivity;->access$800(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/message/ImageMessage;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/message/ImageMessage;->getRemoteUri()Landroid/net/Uri;

    move-result-object v5

    goto :goto_2

    :cond_4
    iget-object v5, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {v5}, Lio/rong/imkit/activity/PicturePagerActivity;->access$800(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/message/ImageMessage;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/message/ImageMessage;->getLocalUri()Landroid/net/Uri;

    move-result-object v5

    :goto_2
    invoke-direct {p1, v2, v3, v4, v5}, Lio/rong/imkit/activity/PicturePagerActivity$ImageInfo;-><init>(Lio/rong/imkit/activity/PicturePagerActivity;ILandroid/net/Uri;Landroid/net/Uri;)V

    .line 134
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$200(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    move-result-object p1

    iget-object v2, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    sget-object v3, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-virtual {v2, v3}, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p1, v0, v2}, Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;->addData(Ljava/util/ArrayList;Z)V

    .line 137
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$100(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/plugin/image/HackyViewPager;

    move-result-object p1

    iget-object v2, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {v2}, Lio/rong/imkit/activity/PicturePagerActivity;->access$200(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    move-result-object v2

    invoke-virtual {p1, v2}, Lio/rong/imkit/plugin/image/HackyViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 138
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1, v1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$602(Lio/rong/imkit/activity/PicturePagerActivity;Z)Z

    .line 139
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$100(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/plugin/image/HackyViewPager;

    move-result-object p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Lio/rong/imkit/plugin/image/HackyViewPager;->setCurrentItem(I)V

    .line 140
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Lio/rong/imkit/activity/PicturePagerActivity;->access$002(Lio/rong/imkit/activity/PicturePagerActivity;I)I

    goto :goto_3

    .line 141
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_6

    .line 142
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$200(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    sget-object v2, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-virtual {v1, v2}, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;->addData(Ljava/util/ArrayList;Z)V

    .line 143
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$200(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/activity/PicturePagerActivity$ImageAdapter;->notifyDataSetChanged()V

    .line 144
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->val$direction:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    sget-object v1, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->FRONT:Lio/rong/imlib/RongCommonDefine$GetMessageDirection;

    invoke-virtual {p1, v1}, Lio/rong/imlib/RongCommonDefine$GetMessageDirection;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 145
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/PicturePagerActivity;->access$100(Lio/rong/imkit/activity/PicturePagerActivity;)Lio/rong/imkit/plugin/image/HackyViewPager;

    move-result-object p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Lio/rong/imkit/plugin/image/HackyViewPager;->setCurrentItem(I)V

    .line 146
    iget-object p1, p0, Lio/rong/imkit/activity/PicturePagerActivity$2;->this$0:Lio/rong/imkit/activity/PicturePagerActivity;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lio/rong/imkit/activity/PicturePagerActivity;->access$002(Lio/rong/imkit/activity/PicturePagerActivity;I)I

    :cond_6
    :goto_3
    return-void
.end method
