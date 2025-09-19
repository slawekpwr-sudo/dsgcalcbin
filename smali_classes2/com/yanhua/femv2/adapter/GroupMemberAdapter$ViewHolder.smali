.class Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "GroupMemberAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/GroupMemberAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field public icon_img:Landroid/widget/ImageView;

.field public nickName:Landroid/widget/TextView;

.field public select_chechbox:Landroid/widget/CheckBox;

.field public tvLetter:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/adapter/GroupMemberAdapter$1;)V
    .locals 0

    .line 144
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter$ViewHolder;-><init>()V

    return-void
.end method
