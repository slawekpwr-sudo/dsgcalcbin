.class Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$4;
.super Ljava/lang/Object;
.source "ServiceMemberListActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;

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

    .line 145
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;->access$100(Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;)Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/ServiceMemberAdapter;->filterData(Ljava/lang/String;)V

    return-void
.end method
