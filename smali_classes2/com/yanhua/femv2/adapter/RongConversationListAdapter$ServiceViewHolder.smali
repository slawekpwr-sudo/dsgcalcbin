.class public Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;
.super Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;
.source "RongConversationListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/RongConversationListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ServiceViewHolder"
.end annotation


# instance fields
.field public customTextView:Landroid/widget/TextView;

.field public memberCountTv:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;


# direct methods
.method protected constructor <init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ServiceViewHolder;->this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)V

    return-void
.end method
