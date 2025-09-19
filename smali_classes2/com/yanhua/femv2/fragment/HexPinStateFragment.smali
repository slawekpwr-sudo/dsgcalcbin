.class public Lcom/yanhua/femv2/fragment/HexPinStateFragment;
.super Landroid/support/v4/app/Fragment;
.source "HexPinStateFragment.java"


# static fields
.field public static final PIN_CONFIG_KEY:Ljava/lang/String; = "pin_config_key"

.field public static final PIN_DEV_RET_KEY:Ljava/lang/String; = "pin_dev_ret_key"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private chipName:Ljava/lang/String;

.field private cpv:Lcom/yanhua/femv2/ui/ChipPinView;

.field private isBtnOk:Z

.field private isPinConnectOK:Z

.field private itemArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation
.end field

.field private lineColorDescList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;",
            ">;"
        }
    .end annotation
.end field

.field private pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

.field private pinDescInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;",
            ">;"
        }
    .end annotation
.end field

.field private pinDevRetMap:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/fragment/HexPinStateFragment;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isBtnOk:Z

    return p1
.end method

.method private getPinState(Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;)I
    .locals 3

    .line 149
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinClase()I

    move-result v0

    .line 150
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinNum()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 153
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDevRetMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    if-ne v1, v0, :cond_1

    const/16 p1, 0x10

    return p1

    .line 157
    :cond_1
    iput-boolean v2, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isPinConnectOK:Z

    const/16 p1, 0x11

    return p1

    :cond_2
    return v2
.end method

.method public static newInstance(Lcom/yanhua/femv2/xml/mode/PinConfig;Ljava/util/HashMap;)Lcom/yanhua/femv2/fragment/HexPinStateFragment;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/xml/mode/PinConfig;",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Byte;",
            ">;)",
            "Lcom/yanhua/femv2/fragment/HexPinStateFragment;"
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;-><init>()V

    .line 49
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "pin_config_key"

    .line 50
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p0, "pin_dev_ret_key"

    .line 51
    invoke-virtual {v1, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 52
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public isBtnOk()Z
    .locals 1

    .line 169
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isBtnOk:Z

    return v0
.end method

.method public isPinConnectOK()Z
    .locals 1

    .line 165
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isPinConnectOK:Z

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 58
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 59
    sget-object p1, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->TAG:Ljava/lang/String;

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    .line 61
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->itemArray:Landroid/util/SparseArray;

    .line 62
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->setView(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 125
    sget-object p3, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->TAG:Ljava/lang/String;

    const-string v0, "onCreateView"

    invoke-static {p3, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const p3, 0x7f0c00ad

    const/4 v0, 0x0

    .line 126
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0900c3

    .line 127
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/ui/ChipPinView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    .line 128
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/ui/ChipPinView;->setPinLineColorDesc(Ljava/util/List;)V

    .line 129
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/ui/ChipPinView;->setPinDescInfo(Ljava/util/List;)V

    .line 130
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->chipName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/ui/ChipPinView;->setChipName(Ljava/lang/String;)V

    const p2, 0x7f0900aa

    .line 131
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/HexPinStateFragment$1;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment$1;-><init>(Lcom/yanhua/femv2/fragment/HexPinStateFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900df

    .line 138
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/HexPinStateFragment$2;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment$2;-><init>(Lcom/yanhua/femv2/fragment/HexPinStateFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public setView(Landroid/os/Bundle;)V
    .locals 10

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isPinConnectOK:Z

    .line 67
    sget-object v1, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->TAG:Ljava/lang/String;

    const-string v2, "setView"

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDevRetMap:Ljava/util/HashMap;

    if-eqz v1, :cond_0

    .line 69
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 71
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 72
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 74
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    if-eqz v1, :cond_2

    .line 75
    invoke-interface {v1}, Ljava/util/List;->clear()V

    :cond_2
    if-eqz p1, :cond_3

    const-string v1, "pin_config_key"

    .line 78
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/xml/mode/PinConfig;

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    iput-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    .line 79
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    const/16 v2, 0x10

    const/16 v3, 0x11

    const/4 v4, 0x0

    if-eqz v1, :cond_4

    const-string v1, "pin_dev_ret_key"

    .line 80
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDevRetMap:Ljava/util/HashMap;

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getVoltageInt()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->setVoltageIntFlag(I)V

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->chipName:Ljava/lang/String;

    .line 83
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPinTotal()I

    move-result p1

    if-lez p1, :cond_5

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPins()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    .line 84
    invoke-virtual {p1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPins()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPinTotal()I

    move-result v1

    if-ne p1, v1, :cond_5

    const/4 p1, 0x0

    .line 85
    :goto_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPinTotal()I

    move-result v1

    if-ge p1, v1, :cond_5

    .line 86
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/PinConfig;->getPins()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;

    .line 87
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v6, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinNum()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 88
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->getPinState(Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;)I

    move-result v8

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getPinName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1}, Lcom/yanhua/femv2/xml/mode/PinConfig$Pin;->getMark()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    xor-int/2addr v1, v0

    invoke-direct {v6, v7, v8, v9, v1}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    .line 87
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_4
    const-string p1, "TEST 2018"

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->chipName:Ljava/lang/String;

    .line 93
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const-string v5, "S"

    invoke-direct {v1, v0, v3, v5, v0}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v5, 0x2

    const-string v6, "Q"

    invoke-direct {v1, v5, v4, v6, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v5, 0x3

    const-string v6, "W"

    invoke-direct {v1, v5, v2, v6, v0}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v5, 0x4

    const-string v6, "GND"

    invoke-direct {v1, v5, v0, v6, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/16 v5, 0x8

    const-string v6, "Vcc"

    invoke-direct {v1, v5, v4, v6, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v5, 0x7

    const-string v6, "HOLD"

    invoke-direct {v1, v5, v4, v6, v0}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v5, 0x6

    const-string v6, "C"

    invoke-direct {v1, v5, v0, v6, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;

    const/4 v5, 0x5

    const-string v6, "D"

    invoke-direct {v1, v5, v3, v6, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinDescInfo;-><init>(IILjava/lang/String;Z)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    new-instance v1, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const v5, -0x777778

    .line 104
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f10014d

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v0, v5, v6}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    .line 103
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    new-instance v0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const v1, -0xff0100

    .line 106
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f1003cc

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v1, v5}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    .line 105
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    new-instance v0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const/16 v1, -0x100

    .line 108
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f100253

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v1, v4}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    .line 107
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    new-instance v0, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;

    const/high16 v1, -0x10000

    .line 110
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v4, 0x7f10027d

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v3, v1, v2}, Lcom/yanhua/femv2/ui/ChipPinView$PinLineColorDesc;-><init>(IILjava/lang/String;)V

    .line 109
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    if-eqz p1, :cond_6

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->lineColorDescList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/ChipPinView;->setPinLineColorDesc(Ljava/util/List;)V

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->pinDescInfoList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/ChipPinView;->setPinDescInfo(Ljava/util/List;)V

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->chipName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/ChipPinView;->setChipName(Ljava/lang/String;)V

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->cpv:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/ChipPinView;->reDrawView()V

    :cond_6
    return-void
.end method
