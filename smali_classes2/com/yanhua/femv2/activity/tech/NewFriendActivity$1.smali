.class Lcom/yanhua/femv2/activity/tech/NewFriendActivity$1;
.super Ljava/lang/Object;
.source "NewFriendActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 114
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/NewFriendActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/NewFriendActivity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/tech/NewFriendActivity;->access$000(Lcom/yanhua/femv2/activity/tech/NewFriendActivity;Ljava/lang/String;)V

    return-void
.end method
