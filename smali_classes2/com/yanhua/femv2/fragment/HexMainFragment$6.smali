.class Lcom/yanhua/femv2/fragment/HexMainFragment$6;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->shareFileToPrivateGroup(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

.field final synthetic val$tagId:Ljava/lang/String;

.field final synthetic val$type:Lio/rong/imlib/model/Conversation$ConversationType;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 0

    .line 967
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->val$type:Lio/rong/imlib/model/Conversation$ConversationType;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->val$tagId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 2

    .line 975
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const v1, 0x7f10043b

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 2

    .line 970
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->val$type:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$6;->val$tagId:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$1200(Lcom/yanhua/femv2/fragment/HexMainFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method
