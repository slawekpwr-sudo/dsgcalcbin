.class Lcom/yanhua/femv2/common/AppContext$1;
.super Ljava/lang/Object;
.source "AppContext.java"

# interfaces
.implements Lio/rong/imkit/RongIM$IGroupMembersProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/common/AppContext;->initRongCloud()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/common/AppContext;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/common/AppContext;)V
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/yanhua/femv2/common/AppContext$1;->this$0:Lcom/yanhua/femv2/common/AppContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getGroupMembers(Ljava/lang/String;Lio/rong/imkit/RongIM$IGroupMemberCallback;)V
    .locals 1

    .line 423
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    new-instance v0, Lcom/yanhua/femv2/common/AppContext$1$1;

    invoke-direct {v0, p0, p2}, Lcom/yanhua/femv2/common/AppContext$1$1;-><init>(Lcom/yanhua/femv2/common/AppContext$1;Lio/rong/imkit/RongIM$IGroupMemberCallback;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupMembers(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method
