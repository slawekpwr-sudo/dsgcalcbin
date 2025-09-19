.class public final Lcom/yanhua/femv2/common/C$RPC$CMD;
.super Ljava/lang/Object;
.source "C.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/common/C$RPC;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CMD"
.end annotation


# static fields
.field public static final CMD_CCDP_ACCEPT_ASSIST:I = 0xa40012

.field public static final CMD_CCDP_ACCEPT_FRIEND:I = 0xa4001f

.field public static final CMD_CCDP_ADD_ACTIVEINFO:I = 0xa40005

.field public static final CMD_CCDP_ADD_EVALUATE:I = 0xa40019

.field public static final CMD_CCDP_ADD_FRIEND:I = 0xa4001e

.field public static final CMD_CCDP_ADD_GROUP:I = 0xa40022

.field public static final CMD_CCDP_ADD_JUDGEACTIVEINFO:I = 0xa40006

.field public static final CMD_CCDP_ADD_REPORTGROUP:I = 0xa40026

.field public static final CMD_CCDP_ADD_USERAUTHENTICATION:I = 0xa4000f

.field public static final CMD_CCDP_ASSITOR_SETTING:I = 0xa4004c

.field public static final CMD_CCDP_BIND_DEVUSER:I = 0xa40050

.field public static final CMD_CCDP_CONTACTS:I = 0xa4004b

.field public static final CMD_CCDP_DELETE_ASSISTMETORECORD:I = 0xa40029

.field public static final CMD_CCDP_DELETE_ASSISTTOMERECORD:I = 0xa40028

.field public static final CMD_CCDP_DELETE_FRIEND:I = 0xa40020

.field public static final CMD_CCDP_END_ASSIST:I = 0xa40013

.field public static final CMD_CCDP_FORGET_PASSWORD:I = 0xa4004f

.field public static final CMD_CCDP_GET_DEVICE_LIST:I = 0xa40051

.field public static final CMD_CCDP_GET_GROUP_LIMIT_INFO_LIST_BAN:I = 0xa40058

.field public static final CMD_CCDP_GET_GROUP_LIMIT_INFO_LIST_CONFINED:I = 0xa4005b

.field public static final CMD_CCDP_GET_REGISTER_CODE:I = 0xa4004e

.field public static final CMD_CCDP_GET_RONG_TOKEN:I = 0xa40010

.field public static final CMD_CCDP_GROUP_ADD_MEMBER:I = 0xa40053

.field public static final CMD_CCDP_GROUP_GET_MEMBERS:I = 0xa4005e

.field public static final CMD_CCDP_GROUP_GET_SALES_MEMBER:I = 0xa40060

.field public static final CMD_CCDP_GROUP_GET_TECH_MEMBER:I = 0xa40062

.field public static final CMD_CCDP_GROUP_USR_LIMIT_BAN:I = 0xa40056

.field public static final CMD_CCDP_GROUP_USR_LIMIT_CONFINED:I = 0xa40059

.field public static final CMD_CCDP_GROUP_USR_LIMIT_LIFT_BAN:I = 0xa40057

.field public static final CMD_CCDP_GROUP_USR_LIMIT_LIFT_CONFINED:I = 0xa4005c

.field public static final CMD_CCDP_GROUP_USR_REMOVE:I = 0xa40055

.field public static final CMD_CCDP_HEARTBEAT:I = 0xa40004

.field public static final CMD_CCDP_HISTORY_DIAGNOSIS:I = 0xa4003b

.field public static final CMD_CCDP_HISTORY_DIAGNOSIS_DETAILE:I = 0xa4003d

.field public static final CMD_CCDP_HISTORY_DIAGNOSIS_DETAILE_COUNT:I = 0xa4003e

.field public static final CMD_CCDP_LOGIN:I = 0xa40001

.field public static final CMD_CCDP_LOGOUT:I = 0xa40003

.field public static final CMD_CCDP_MODIFY_USERINFO:I = 0xa4000c

.field public static final CMD_CCDP_PUSHDEVICEID:I = 0xa40014

.field public static final CMD_CCDP_PUSHREMOTECONTROL:I = 0xa40015

.field public static final CMD_CCDP_PUSHURL:I = 0xa4002b

.field public static final CMD_CCDP_PUSH_CONTROLCMD:I = 0xa40033

.field public static final CMD_CCDP_PUSH_DEVICEID:I = 0xa40032

.field public static final CMD_CCDP_PUSH_DISMISSGROUPMSG:I = 0xa40035

.field public static final CMD_CCDP_PUSH_ENDASSIST:I = 0xa40034

.field public static final CMD_CCDP_PUSH_FRIENDRELATION:I = 0xa40036

.field public static final CMD_CCDP_PUSH_REQASSIST:I = 0xa40030

.field public static final CMD_CCDP_PUSH_RESPASSIST:I = 0xa40031

.field public static final CMD_CCDP_PUSH_SRC_VERSION:I = 0xa4003a

.field public static final CMD_CCDP_PUSH_USERSTATUS:I = 0xa40037

.field public static final CMD_CCDP_PUSH_USER_STATE:I = 0xa40039

.field public static final CMD_CCDP_QUERY_ASSISTMETO:I = 0xa40016

.field public static final CMD_CCDP_QUERY_ASSISTTOME:I = 0xa40017

.field public static final CMD_CCDP_QUERY_BRANDLIST:I = 0xa40008

.field public static final CMD_CCDP_QUERY_CONTACTSFRIEND:I = 0xa4001d

.field public static final CMD_CCDP_QUERY_FILTERLIST:I = 0xa4001b

.field public static final CMD_CCDP_QUERY_GROUP:I = 0xa40021

.field public static final CMD_CCDP_QUERY_GROUPINFO:I = 0xa40023

.field public static final CMD_CCDP_QUERY_MYFRIEND:I = 0xa4001c

.field public static final CMD_CCDP_QUERY_REASON:I = 0xa4001a

.field public static final CMD_CCDP_QUERY_REPORTREASON:I = 0xa40027

.field public static final CMD_CCDP_QUERY_SERVELIST:I = 0xa40009

.field public static final CMD_CCDP_QUERY_USERBYCONDITIONS:I = 0xa4000e

.field public static final CMD_CCDP_QUERY_USERDETAILINFO:I = 0xa4000a

.field public static final CMD_CCDP_QUERY_USERINFO:I = 0xa4000d

.field public static final CMD_CCDP_QUERY_USERNICKNAME:I = 0xa40054

.field public static final CMD_CCDP_QUITORDELETE_GROUP:I = 0xa40024

.field public static final CMD_CCDP_REGISTER:I = 0xa40000

.field public static final CMD_CCDP_REQASSISTLOG:I = 0xa4003f

.field public static final CMD_CCDP_REQ_ASSIST:I = 0xa40011

.field public static final CMD_CCDP_SELECT_FRIEND_RELATION:I = 0xa4002a

.field public static final CMD_CCDP_SELECT_HISTORY_DIAGNOSIS:I = 0xa4003c

.field public static final CMD_CCDP_SEND_CAPTCHA:I = 0xa40002

.field public static final CMD_CCDP_SET_MAIN_BIND:I = 0xa40052

.field public static final CMD_CCDP_SRC_VERSION:I = 0xa4002c

.field public static final CMD_CCDP_TRANSMIT:I = 0xa4004a

.field public static final CMD_CCDP_UPDATE_ASSISTREPORT:I = 0xa40018

.field public static final CMD_CCDP_UPDATE_GROUP:I = 0xa40025

.field public static final CMD_CCDP_UP_LOAD_PIC:I = 0xa40007


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
