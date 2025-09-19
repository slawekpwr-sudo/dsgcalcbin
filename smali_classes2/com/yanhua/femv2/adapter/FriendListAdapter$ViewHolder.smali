.class Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "FriendListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/FriendListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field public icon_img:Landroid/widget/ImageView;

.field public nickName:Landroid/widget/TextView;

.field public state_tv:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/adapter/FriendListAdapter$1;)V
    .locals 0

    .line 228
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/FriendListAdapter$ViewHolder;-><init>()V

    return-void
.end method
