.class Lcom/yanhua/femv2/activity/RongContactListActivity$2$1;
.super Ljava/lang/Object;
.source "RongContactListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/RongContactListActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/RongContactListActivity$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/RongContactListActivity$2;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/RongContactListActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/RongContactListActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/RongContactListActivity$2;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$000(Lcom/yanhua/femv2/activity/RongContactListActivity;)Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/RongContactListActivity$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/RongContactListActivity$2;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$300(Lcom/yanhua/femv2/activity/RongContactListActivity;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->resetData(Ljava/util/List;)V

    return-void
.end method
